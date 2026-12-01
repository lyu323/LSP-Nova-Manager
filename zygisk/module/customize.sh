SKIPUNZIP=1

# =========================================================
# Utils functions to extract and verify installation package

TMPDIR_FOR_VERIFY="$TMPDIR/.vunzip"
mkdir "$TMPDIR_FOR_VERIFY"

abort_verify() {
  ui_print "*********************************************************"
  ui_print "! $1"
  ui_print "! This zip may be corrupted, please try downloading again"
  abort    "*********************************************************"
}

# Usage: extract <zip> <file> <target dir> [junk_paths: true|false]
extract() {
  local zip="$1"
  local file="$2"
  local dir="$3"
  local junk_paths="${4:-false}" # Defaults to false if not provided
  local opts="-o"
  local file_path hash_path file_basename

  file_basename=$(basename "$file")

  if [ "$junk_paths" = "true" ]; then
    opts="-oj"
    file_path="$dir/$file_basename"
    hash_path="${TMPDIR_FOR_VERIFY}/$file_basename.sha256"
  else
    file_path="$dir/$file"
    hash_path="${TMPDIR_FOR_VERIFY}/$file.sha256"
  fi

  # Extract the file and its hash
  unzip $opts "$zip" "$file" -d "$dir" >/dev/null 2>&1
  [ -f "$file_path" ] || abort_verify "Extracted $file does not exist"

  unzip $opts "$zip" "$file.sha256" -d "${TMPDIR_FOR_VERIFY}" >/dev/null 2>&1
  [ -f "$hash_path" ] || abort_verify "Hash file $file.sha256 does not exist"

  # Read the expected hash and verify it
  local expected_hash
  read -r expected_hash < "$hash_path"
  expected_hash="${expected_hash%% *}" # Strip anything after the actual hash string

  if ! echo "$expected_hash  $file_path" | sha256sum -c -s -; then
    abort_verify "Failed to verify $file"
  fi

  ui_print "- Verified $file"
}
# =========================================================

VERSION=$(grep_prop version "${TMPDIR}/module.prop")
ui_print "- Vector version ${VERSION}"

# ---------------------------------------------------------------------------
# Disable EVERY other LSPosed-family framework.
#
# Vector and LSPosed (any flavour: Zygisk / Riru / the closed-source 2.2.x)
# share the SAME daemon data dir /data/adb/lspd -- modules_config.db,
# .cli_sock, lock, manager.apk. Only ONE of them can own it at a time.
# The old script only looked for the fixed folder "zygisk_lsposed"; newer
# builds use a different module id, escaped this check, and both frameworks
# stayed enabled. The already-active LSPosed then won the race, Vector's daemon
# never started, and the manager kept showing "not activated".
#
# So: read each installed module.prop, disable by id AND by display name.
# Zygisk Next is deliberately NOT matched (it is the Zygisk implementation,
# not an LSPosed framework) and must stay enabled.
# We only create the "disable" marker, never delete module data, so you can
# switch back at any time by removing it / toggling the switch in your root app.
# ---------------------------------------------------------------------------
SELF_MODULE_ID="zygisk_vector"
DISABLED_LIST=""
DISABLED_COUNT=0
for MDIR in /data/adb/modules/*; do
    [ -d "$MDIR" ] || continue
    MPROP="$MDIR/module.prop"
    [ -f "$MPROP" ] || continue
    MID=$(grep_prop id "$MPROP")
    MNAME=$(grep_prop name "$MPROP")
    [ "$MID" = "$SELF_MODULE_ID" ] && continue
    IS_LSPOSED=0
    case "$MID" in
        zygisk_lsposed*|riru_lsposed*|lsposed*) IS_LSPOSED=1 ;;
    esac
    case "$MNAME" in
        *LSPosed*|*lsposed*) IS_LSPOSED=1 ;;
    esac
    [ "$IS_LSPOSED" = 1 ] || continue
    [ -f "$MDIR/disable" ] || touch "$MDIR/disable"
    DISABLED_LIST="$DISABLED_LIST $MID"
    DISABLED_COUNT=$((DISABLED_COUNT + 1))
done
if [ "$DISABLED_COUNT" -gt 0 ]; then
    ui_print "*********************************************************"
    ui_print "! Disabled $DISABLED_COUNT conflicting LSPosed framework(s):"
    ui_print "! $DISABLED_LIST"
    ui_print "! Both frameworks share /data/adb/lspd -- only one can be active."
    ui_print "! A REBOOT IS REQUIRED or Vector will stay NOT ACTIVATED."
    ui_print "*********************************************************"
else
    ui_print "- No conflicting LSPosed framework found"
fi

# 1. Map architecture to standard ABI paths, eliminating duplicate logic
case "$ARCH" in
    arm|arm64)
        ABI32="armeabi-v7a"
        ABI64="arm64-v8a"
        ;;
    x86|x64)
        ABI32="x86"
        ABI64="x86_64"
        ;;
    *)
        abort "! Unsupported platform: $ARCH"
        ;;
esac
ui_print "- Device platform: $ARCH ($ABI32 / $ABI64)"

ui_print "- Extracting root module files"
for file in module.prop action.sh service.sh uninstall.sh sepolicy.rule framework/vector.dex cli daemon.apk daemon manager.apk; do
    extract "$ZIPFILE" "$file" "$MODPATH"
done

ui_print "- Extracting Zygisk libraries"
mkdir -p "$MODPATH/zygisk"

# Extract 32-bit lib
extract "$ZIPFILE" "lib/$ABI32/libzygisk.so" "$MODPATH/zygisk" true
mv "$MODPATH/zygisk/libzygisk.so" "$MODPATH/zygisk/${ABI32}.so"

# Extract 64-bit lib if supported
if [ "$IS64BIT" = true ]; then
    extract "$ZIPFILE" "lib/$ABI64/libzygisk.so" "$MODPATH/zygisk" true
    mv "$MODPATH/zygisk/libzygisk.so" "$MODPATH/zygisk/${ABI64}.so"
fi

if [ "$API" -ge 29 ]; then
    ui_print "- Extracting dex2oat binaries"
    mkdir -p "$MODPATH/bin"

    # Extract 32-bit binaries
    extract "$ZIPFILE" "bin/$ABI32/dex2oat" "$MODPATH/bin" true
    extract "$ZIPFILE" "bin/$ABI32/liboat_hook.so" "$MODPATH/bin" true
    mv "$MODPATH/bin/dex2oat" "$MODPATH/bin/dex2oat32"
    mv "$MODPATH/bin/liboat_hook.so" "$MODPATH/bin/liboat_hook32.so"

    # Extract 64-bit binaries
    if [ "$IS64BIT" = true ]; then
        extract "$ZIPFILE" "bin/$ABI64/dex2oat" "$MODPATH/bin" true
        extract "$ZIPFILE" "bin/$ABI64/liboat_hook.so" "$MODPATH/bin" true
        mv "$MODPATH/bin/dex2oat" "$MODPATH/bin/dex2oat64"
        mv "$MODPATH/bin/liboat_hook.so" "$MODPATH/bin/liboat_hook64.so"
    fi

    ui_print "- Patching binaries for anti-detection"
    DEV_PATH=$(tr -dc 'a-z0-9' </dev/urandom | head -c 32)
    # Patch only if the file successfully exists
    [ -f "$MODPATH/daemon.apk" ] && sed -i "s/5291374ceda0aef7c5d86cd2a4f6a3ac/$DEV_PATH/g" "$MODPATH/daemon.apk"
    [ -f "$MODPATH/bin/dex2oat32" ] && sed -i "s/5291374ceda0aef7c5d86cd2a4f6a3ac/$DEV_PATH/" "$MODPATH/bin/dex2oat32"
    [ -f "$MODPATH/bin/dex2oat64" ] && sed -i "s/5291374ceda0aef7c5d86cd2a4f6a3ac/$DEV_PATH/" "$MODPATH/bin/dex2oat64"
else
    extract "$ZIPFILE" 'system.prop' "$MODPATH"
fi

ui_print "- Setting permissions"
set_perm_recursive "$MODPATH" 0 0 0755 0644
[ -d "$MODPATH/bin" ] && set_perm_recursive "$MODPATH/bin" 0 2000 0755 0755 u:object_r:xposed_file:s0

set_perm "$MODPATH/daemon" 0 0 0744
set_perm "$MODPATH/cli" 0 0 0744

if [ "$(grep_prop ro.maple.enable)" = "1" ]; then
    ui_print "- Add ro.maple.enable=0"
    echo "ro.maple.enable=0" >>"$MODPATH/system.prop"
fi

ui_print "- Welcome to Vector!"
ui_print "*********************************************************"
ui_print "! REMINDER: REBOOT NOW. Until you reboot, the manager will still show"
ui_print "! 'not activated' and the system status page will show SELinux not loaded."
ui_print "*********************************************************"
