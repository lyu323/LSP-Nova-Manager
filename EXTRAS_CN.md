# 轻净 LSPosed · 定制说明（v3.0.0-custom）

## 桌面两个图标 —— 已根治

根因：`manager/src/debug/AndroidManifest.xml` 额外声明了
`org.matrix.vector.manager.demo.DemoActivity` 作为**第二个 LAUNCHER**。
CI 用 `assembleDebug` 构建，manifest 合并后桌面就出现
「轻净 LSPosed」+「Vector demo states」两个图标（用户实测截图）。

修复：把 debug manifest 改成空 manifest，只保留 `src/main` 的
`MainActivity` 一个启动入口。DemoActivity 代码仍在，可通过应用内访问，不再占桌面位置。

## 覆盖更新、不出现两个 App

| 项 | 值 |
| --- | --- |
| applicationId | `com.lyu323.lightclean.manager`（固定，永不再换） |
| namespace | `org.matrix.vector.manager`（保持，避免 R 类全崩） |
| 签名 | `manager/lightclean.keystore` 随仓库分发，CI / 本地一致 |
| 结果 | 新版本直接**覆盖**旧版本，不会新增第二个 App |

旧包名 `org.matrix.vector.manager` 的残留可在首页卡片点「清理旧版残留」卸载。
KSU 刷写包与主模块也做了同样的静默清理。

## 改名与 UI

- 应用名：`轻净 LSPosed 管理器` → **轻净 LSPosed**
- 首页「轻净增强」卡片对齐官方概览页：设备 / 系统 / API / 架构 / 包名
- 三个入口：复制诊断信息、检查 GitHub 更新、清理旧版残留
- 状态标题保持短文案（之前改成过长句子导致首页竖排崩坏，已回滚）
- 9 色主题预设、默认蓝 `#4A7BF0`、启动图标亮蓝 / 暗蓝

## 为什么「Vector 未运行 / 模块列表空」

**你装的是 Manager APK，不是框架。** 管理器只是 UI 壳，没有 Zygisk daemon
就起不来。设备上官方 `LSPosed 2.2.2 (7954) / API 102` 已激活的话，
继续用官方管理器即可；这个定制版是独立工具，**不要混装 / 覆盖装**。

要让定制版自己接管框架：Actions → `Build Framework Zip` 产出完整
Zygisk zip → KSU / Magisk 刷入 → 重启。

## 源码定位

| 想改什么 | 文件 |
| --- | --- |
| 应用名 | `manager/src/main/res/values/strings.xml` |
| 桌面图标数量 | `manager/src/debug/AndroidManifest.xml`（保持空） |
| 首页增强卡片 | `manager/.../ui/screens/home/LightCleanExtras.kt` |
| 状态文案 | `manager/src/main/res/values{,-zh-rCN}/strings.xml` |
| 主题预设 | `manager-ui/.../theme/SeedScheme.kt` |
| 签名 | `manager/lightclean.keystore` + `manager/build.gradle.kts` |
| 独立包名 | `manager/build.gradle.kts` 的 `applicationId` |

框架核心 `daemon / zygisk / native / xposed` 一行没动，保持 libxposed API 102 兼容。

## 构建

- Manager APK：Actions → `Build Manager APK`（已验证成功）
- 完整框架 zip：Actions → `Build Framework Zip`
- GPL-3.0，保留上游 LICENSE 与全部版权声明
