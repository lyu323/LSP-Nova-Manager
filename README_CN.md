# Vector 轻净定制版

> 这是 **JingMatrix/Vector**（原 LSPosed 开源维护分支）的个人定制 fork，GPL-3.0。
> 上游：https://github.com/JingMatrix/Vector ｜ 许可证见 [LICENSE](LICENSE)

## 这个仓库是什么

LSPosed 生态里有两个来源：

- **截图里的 `LSPosed 2.2.2 (7954) / API 102`**：由原团队发布，但**闭源**，只通过 Telegram 分发，GitHub 上没有对应源码。[citation:8]
- **本仓库的上游 JingMatrix/Vector**：完全开源（GPL-3.0）、活跃维护，稳定版支持 libxposed API 100 / 101 / **102**，适配 Android 16。[citation:3]

所以「找 LSP 源码」能拿到并合法再分发的是后者。本仓库在它的基础上做**界面与品牌定制**，不改框架核心逻辑，保持与上游同步的能力。

## 已做的定制

| 项目 | 位置 | 改动 |
| --- | --- | --- |
| 应用名 | `manager/src/main/res/values/strings.xml` | `Vector` → `Vector 轻净定制版` |
| 默认主题色 | `manager-ui/.../theme/SeedScheme.kt` | 种子色改为蓝 `#4A7BF0`，预设里补了青 `#12B5A5` |
| 启动图标背景 | `manager/src/main/res/values{,-night}/colors.xml` | 亮色蓝 / 暗色深蓝 |
| 构建入口 | `.github/workflows/build-manager.yml` | 单独构建 Manager APK 并上传 |
| 中文文档 | `README_CN.md` / `CUSTOMIZATION.md` | 本文件与定制指南 |

框架核心（`daemon` / `zygisk` / `native` / `xposed`）**一行没动**，避免破坏兼容性与 Xposed API 一致性。

## 怎么用

- **要框架本体**：优先使用上游官方 Release（已签名、兼容性验证过）。本仓库是定制源码，刷入前请理解风险。
- **要定制版 APK**：在 Actions 里手动运行 `Build Manager APK`，或推一个 `v*` tag 自动构建并发布到 Release。
- **不要覆盖安装不同分支的 LSPosed**，先卸载重启再刷。

## 构建

```bash
git clone --recurse-submodules https://github.com/lyu323/LSPosed-Vector-Custom.git
cd LSPosed-Vector-Custom
./gradlew zipAll        # 完整 Zygisk 模块 zip（含框架 + 管理器）
```

完整构建需要 JDK 21、Android SDK / NDK r29、CMake、Ninja、pnpm、Gradle 9.x，以及 `libxposed/api`、`libxposed/service` 子模块。
GitHub Actions 的 `Build Manager APK` 只构建管理器 APK，依赖更少、更快。

## 许可证与署名

GPL-3.0，保留上游 LICENSE 与所有版权声明。任何再分发都必须同样开源。
