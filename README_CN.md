# 轻净 LSPosed

> JingMatrix/Vector（原 LSPosed 开源维护分支）的个人定制 fork，GPL-3.0。
> 上游：https://github.com/JingMatrix/Vector

**v3.0.0-custom**：单桌面图标、固定包名 `com.lyu323.lightclean.manager` +
固定签名，覆盖更新不产生第二个 App；改名「轻净 LSPosed」；首页增强卡片。

## 下载（只下最新这一个）

| 文件 | 直链 |
| --- | --- |
| 管理器 APK | https://github.com/lyu323/LSP-Nova-Manager/releases/latest/download/LSP-Nova-Manager.apk |

主模块（轻净 · 广告精简）与 KSU 刷写包：
https://github.com/lyu323/LSPosed-AdCleaner/releases/latest

## 先读

截图里的 `LSPosed 2.2.2 (7954) / API 102` 是官方闭源构建，GitHub 无对应源码；
开源且支持 API 102 / Android 16 的是 JingMatrix/Vector。本仓库只做界面与品牌定制，
框架核心一行没动。

**这是 Manager，不是框架。** 只装 APK 会显示「未激活 / 模块列表空」，
需要另刷完整 Zygisk zip 并重启。官方框架已激活的话继续用官方管理器即可，不要混装。

## 构建

```bash
git clone --recurse-submodules https://github.com/lyu323/LSP-Nova-Manager.git
./gradlew :manager:assembleDebug   # 仅 Manager APK
./gradlew zipAll                   # 完整 Zygisk 框架 zip
```

GPL-3.0，保留上游 LICENSE 与所有版权声明。详见 [EXTRAS_CN.md](EXTRAS_CN.md)。
