# 定制指南（想改更多看这里）

本 fork 只改了「不影响编译」的资源与常量，方便安全地继续叠加定制。

## 可以放心改

- `manager/src/main/res/values/strings.xml` → `app_name`（`translatable="false"`，不影响 18 语言翻译）
- `manager-ui/src/main/kotlin/org/matrix/vector/ui/theme/SeedScheme.kt` → `DEFAULT_SEED` / `PRESETS`
- `manager/src/main/res/values/colors.xml` + `values-night/colors.xml` → 启动图标背景
- `manager/src/main/kotlin/org/matrix/vector/manager/ui/theme/Theme.kt` → 动态取色 / AMOLED / 主题模式开关
- `manager-ui/src/main/kotlin/org/matrix/vector/ui/ColorWheel.kt` → 取色器交互

## 不建议改

- `settings.gradle.kts` 的 `rootProject.name`：框架名 `FRAMEWORK_NAME` 由它推导，改了会让模块通过 `getFrameworkName()` 识别到不同框架，可能破坏兼容性。
- `daemon` / `zygisk` / `native` / `xposed` / `hiddenapi`：涉及 ART hooking 与 libxposed API 102，改动需完整 NDK 构建与真机验证。
- 任何 `module.prop` 里的 id：升级路径与数据库连续性依赖它。

## 加功能的安全姿势

优先在 `manager` / `manager-ui` 两个模块里加 Compose 页面或设置项，不要碰注入链路。
每次改完跑一次 `./gradlew :manager:assembleDebug` 验证能编译，再考虑完整 `zipAll`。

## 同步上游

```bash
git remote add upstream https://github.com/JingMatrix/Vector.git
git fetch upstream
git merge upstream/master     # 定制改动集中在少数文件，冲突好处理
```
