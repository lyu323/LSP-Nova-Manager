# 轻净 LSPosed 管理器 · 定制说明（v2.0.0-custom）

## 装不上 / 签名冲突（已修）

之前的定制版与旧定制版同包名 `org.matrix.vector.manager`，但每次 CI 用 AGP 默认
debug key（runner 全新）→ **签名不一致**，vivo 提示「软件包与现有软件包存在冲突」。

修复：

| 改动 | 效果 |
| --- | --- |
| `applicationId` → `com.lyu323.lightclean.manager` | 与官方 `org.lsposed.manager`、旧定制版都不冲突，可直接装 |
| `namespace` 保持 `org.matrix.vector.manager` | R / BuildConfig 包名不变，源码不用大改，不破坏构建 |
| `manager/lightclean.keystore` 随仓库分发 | `build.gradle.kts` 自动优先用它，CI / 本地签名永远一致，以后可覆盖升级 |

> 这是**开发用签名**，不含私密凭证；提交到仓库正是为了让签名固定。

## 改名与 UI

- 应用名：`Vector 轻净定制版` → **「轻净 LSPosed 管理器」**
- **修复首页竖排崩坏**：之前把 `status_inactive` 等状态标题改成了长句，
  撑爆了单行大标题组件。现在状态标题恢复短文案，长排查引导只放在
  `modules_no_daemon`（模块页多行文本，显示正常）。
- 首页新增 **「轻净增强」卡片**（`LightCleanExtras.kt`）：仿官方概览页显示
  设备 / 系统 / 架构，附「复制诊断信息」按钮，并提示框架未激活时去系统状态。
- 主题：默认蓝 `#4A7BF0`，预设 9 色；启动图标亮蓝 / 暗蓝。

## 为什么「Vector 未运行 / 模块列表空」

**你装的是 Manager APK，不是框架。** 管理器只是 UI 壳，没有 Zygisk 框架 daemon
就起不来。你设备上官方 `LSPosed 2.2.2 (7954) / API 102` 是**已激活**的，
继续用官方管理器即可；这个定制版是独立工具，**不要混装 / 覆盖装**。

要让定制版自己接管框架：在 Actions 跑 `Build Framework Zip` 产出完整
Zygisk zip → 在 KSU / Magisk 里刷入 → 重启。注意不同分支不要覆盖安装。

## 保留的源码定位

| 想要改什么 | 文件 |
| --- | --- |
| 应用名 | `manager/src/main/res/values/strings.xml` |
| 状态文案 | `manager/src/main/res/values{,-zh-rCN}/strings.xml` |
| 主题预设 | `manager-ui/.../theme/SeedScheme.kt` |
| 首页增强卡片 | `manager/.../ui/screens/home/LightCleanExtras.kt` |
| 图标背景 | `manager/src/main/res/values{,-night}/colors.xml` |
| 签名 | `manager/lightclean.keystore` + `manager/build.gradle.kts` |
| 独立包名 | `manager/build.gradle.kts` 的 `applicationId` |

框架核心 `daemon / zygisk / native / xposed` 一行没动，保持 libxposed API 102 兼容。

## 构建

- Manager APK：Actions → `Build Manager APK`（CI 已验证成功）
- 完整框架 zip：Actions → `Build Framework Zip`
- 本地：`./gradlew :manager:assembleDebug` / `./gradlew zipAll`

GPL-3.0，保留上游 LICENSE 与全部版权声明，再分发必须同样开源。
