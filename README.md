# LSP Nova · 完整 LSP 模块管理器

> 这不是演示壳。它是 **JingMatrix/Vector（原 LSPosed 活跃续作）完整源码的定制 fork**，
> 已同步到上游最新提交 `7afa2b83a37c`（2026-11-30），保留了全部模块管理能力，
> 并做了中文、品牌色、首页增强卡片与新手向文案的界面定制。GPL-3.0。

## 📦 下载（只下最新这两个）

| 文件 | 直链 | 用途 |
| :-- | :-- | :-- |
| 管理器 APK | **https://github.com/lyu323/LSP-Nova-Manager/releases/latest/download/LSP-Nova-Manager.apk** | 手机上装它，管模块 |
| 完整框架包 | **https://github.com/lyu323/LSP-Nova-Manager/releases/latest/download/LSP-Nova-Framework.zip** | Root 管理器里刷它，框架才激活 |

> 也可以打开 https://github.com/lyu323/LSP-Nova-Manager/releases/latest 手动挑附件。

## ✅ 它是完整的，能做什么

| 功能 | 说明 |
| :-- | :-- |
| 模块管理 | 列出已安装模块、启用 / 停用、查看版本与更新 |
| 作用域 | 逐模块勾选「对哪些 App 生效」，支持搜索与批量选 |
| 框架状态 | 已激活 / 版本不匹配 / SELinux / dex2oat / API 版本逐项体检 |
| 日志 | 详细日志、崩溃堆栈、日志导出与分享 |
| 模块仓库 | 在线仓库浏览、Release 说明、下载安装模块 |
| 更新与安装 | 框架更新、管理器安装、模块安装、备份恢复、快捷方式 |
| 故障排查 | 一键生成诊断信息、常见问题指引 |
| 界面 | Material 3 Expressive、9 色主题预设、深浅色 / AMOLED、中文界面 |

源码位置：`manager/`（69 个 Kotlin 文件）+ `manager-ui/`（Compose 组件库）+ `daemon/` `zygisk/` `native/` `xposed/`（框架核心，一行未动）。

## 🚀 新手 4 步（按顺序做，别跳）

1. **刷框架**：下载上面的 `LSP-Nova-Framework.zip`，打开 Magisk / KernelSU / APatch → 模块 → 从本地安装 → 选中 zip → **重启**。
   （Magisk 用户先在设置里打开 Zygisk）
2. **开管理器**：装 `LSP-Nova-Manager.apk`，重启后从通知栏或桌面图标打开，首页应显示「已激活」。
3. **装模块**：在「模块仓库」里挑模块下载安装，或直接安装模块 APK。
4. **勾选 + 选作用域**：在「模块」页打开模块开关 → 进入模块 → 选「作用域」→ 勾选目标 App → 生效。

⚠️ **只装 APK 不刷框架，会显示「未激活 / 模块列表为空」**——管理器是控制台，框架本体是那个 zip。
本仓库使用独立包名 `com.lyu323.lightclean.manager` 与随仓库分发的固定签名，**不要与官方 Vector 管理器混装**；
版本更新是覆盖安装，不会多出一个图标。

## 🔧 自己构建（GitHub Actions，无需本地环境）

在 https://github.com/lyu323/LSP-Nova-Manager/actions 手动运行：

- `Build Manager APK` → 编译 `:manager:assembleDebug`，产出 APK 并发布到 Releases
- `Build Framework Zip` → 编译 `zipAll`，产出完整 Zygisk 刷写包并发布到同一 Release

本地：

```bash
git clone --recurse-submodules https://github.com/lyu323/LSP-Nova-Manager.git
./gradlew :manager:assembleDebug   # 管理器 APK
./gradlew zipAll                   # 完整框架 zip（需要 NDK / CMake / Ninja）
```

## 📄 依据与协议

- 上游：https://github.com/JingMatrix/Vector （最新提交 `7afa2b83a37c`，v2.2 起支持 Android 17）
- 本仓库：完整源码 fork + 界面定制，框架核心保持 libxposed API 兼容
- 协议：GPL-3.0，保留上游 LICENSE 与全部版权声明
- 更细的定制说明见 [EXTRAS_CN.md](EXTRAS_CN.md) 与 [CUSTOMIZATION.md](CUSTOMIZATION.md)
