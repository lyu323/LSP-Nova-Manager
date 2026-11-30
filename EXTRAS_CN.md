# 定制版：功能清单与故障排查

## 截图「Vector 未运行，因此无法列出模块」是什么意思

**你装的是管理器 APK，不是框架。** 管理器只是 UI 壳，真正让模块生效的是
Zygisk 模块（daemon + native + xposed）。只装 Manager 时 daemon 根本没起来，模块列表自然是空的。

按顺序做：

1. 打开本应用 **主页 → 系统状态**，看框架给出的具体原因（已把空状态文案改成这段引导）
2. 在 KernelSU / Magisk 里刷入**完整的 Vector 框架 zip**，然后**重启**
   - 用上游官方 Release（推荐，已签名验证），或在 Actions 里跑本仓库的 `Build Framework Zip`
   - `./gradlew zipAll` 本地构建也可以
3. 确认 **Zygisk Next 已启用**且版本兼容（截图里 1.5.2 可用）
4. **不要和官方闭源 LSPosed 2.2.2 / API 102 混装或覆盖安装** —— 不同分支签名与框架名不同，
   先卸载、重启，再刷入其中一套
5. 框架起来后，本应用模块页就会列出模块；再回头在 LSPosed 里启用「轻净」并勾选作用域

> 如果你原来用的是官方闭源版（截图里 `LSPosed 2.2.2 (7954) / API 102`），
> 直接继续用那套更省事；本定制版 Manager 主要给刷了开源 Vector 框架的人用。

## 已落地的 UI / 功能定制

| 项目 | 文件 | 效果 |
| --- | --- | --- |
| 应用名 | `manager/.../values/strings.xml` | Vector 轻净定制版 |
| 默认主题色 | `manager-ui/.../SeedScheme.kt` | 蓝 `#4A7BF0`，预设扩到 9 色 |
| 启动图标背景 | `values{,-night}/colors.xml` | 亮蓝 / 暗蓝 |
| 空状态引导 | `values-zh-rCN/strings.xml` | 「未运行」页给出 4 步可操作排查 |
| 状态文案 | 同上 | 已激活 / 未激活 / 异常 都带下一步提示 |
| 中文文档 | `README_CN.md` / `CUSTOMIZATION.md` / 本文件 | 源码定位、构建、诊断 |
| Manager 构建 | `.github/workflows/build-manager.yml` | 一键产出 Manager APK，CI 已验证成功 |
| 完整框架构建 | `.github/workflows/build-framework.yml` | `workflow_dispatch` 产出 Zygisk zip |

## 还能继续加什么（都在 manager 层，安全）

- 状态页加「复制诊断信息」按钮（把版本 / API / Root 方案 / Zygisk 状态一键复制）
- 模块页空状态加「跳到系统状态」按钮
- 设置页加主题预设快捷切换、AMOLED 开关置顶
- 加一个「关于」页：上游链接、GPL-3.0 声明、定制项清单
- 日志页加按模块过滤与导出

这些只动 `manager` / `manager-ui` 的 Compose 代码，不碰 `daemon` / `zygisk` / `native` / `xposed`，
不会破坏 libxposed API 102 兼容性。改完跑 `./gradlew :manager:assembleDebug` 验证即可。

## 许可证

GPL-3.0，保留上游 LICENSE 与全部版权声明，再分发必须同样开源。
