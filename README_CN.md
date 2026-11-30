# 轻净 LSPosed 管理器

> JingMatrix/Vector（原 LSPosed 开源维护分支）的个人定制 fork，GPL-3.0。
> 上游：https://github.com/JingMatrix/Vector

**v2.0.0-custom**：独立包名 `com.lyu323.lightclean.manager` + 固定签名，
不再与官方 `org.lsposed.manager` 或旧定制版冲突；改名、修首页崩坏、加增强卡片。

## 先读

截图里的 `LSPosed 2.2.2 (7954) / API 102` 是官方**闭源**构建，GitHub 无对应源码；
开源且支持 API 102 / Android 16 的是 JingMatrix/Vector。本仓库在它基础上只做
界面与品牌定制，框架核心一行没动。

**这是 Manager，不是框架。** 只装 APK 会显示「未激活 / 模块列表空」，
需要另刷完整 Zygisk zip 并重启。官方框架已激活的话继续用官方管理器即可，不要混装。

## 已定制

- 应用名「轻净 LSPosed 管理器」，独立包名 + 固定签名
- 默认主题蓝 `#4A7BF0`，9 色预设，启动图标亮蓝 / 暗蓝
- 首页「轻净增强」卡片：设备 / 系统 / 架构 + 一键复制诊断
- 模块页空状态 4 步排查引导（中英文）
- 中文文档：[EXTRAS_CN.md](EXTRAS_CN.md)、[CUSTOMIZATION.md](CUSTOMIZATION.md)
- CI：`Build Manager APK` / `Build Framework Zip`

## 构建

```bash
git clone --recurse-submodules https://github.com/lyu323/LSPosed-Vector-Custom.git
./gradlew :manager:assembleDebug   # 仅 Manager APK
./gradlew zipAll                   # 完整 Zygisk 框架 zip
```

完整构建需 JDK 21 / Android SDK / NDK r29 / CMake / Ninja / pnpm / Gradle 9.x 与
libxposed api、service 子模块。

## 许可证

GPL-3.0，保留上游 LICENSE 与所有版权声明。
