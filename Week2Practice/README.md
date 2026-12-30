# Game Gallery

Game Gallery 是一个 HarmonyOS API 26 的单页校园独立游戏作品展厅。页面以深色展厅风格展示 16 个本地静态模拟作品：顶部编辑精选横幅、横向滑动的「本周精选」，以及向下滚动时组头原生吸顶的双列瀑布流「全部作品」。

## 功能

- 编辑精选横幅展示主推作品，并叠加标题、标语与工作室。
- 精选横条可左右滑动，展示 6 个精选作品。
- 全部 16 个作品由 `LazyForEach` 按需渲染，以双列不等高瀑布流排布。
- 上滑先由外层 `List` 滚动至「全部作品」吸顶，再由 `WaterFlow` 滚动作品；下滑时 `WaterFlow` 先回到首项，再由外层解除吸顶。
- 不包含收藏、筛选、页面跳转、网络请求、轮播定时器或业务状态管理。

## 技术栈

HarmonyOS API 26（Stage 模型） · ArkTS · ArkUI · Hvigor

应用包名：`com.example.week2practice`。

## 目录结构

```text
Week2Practice/
├── README.md
├── REQUIREMENTS.md
├── TESTCASE.md
├── CHANGELOG.md
├── AppScope/
└── entry/src/main/
    ├── ets/
    │   ├── pages/Index.ets
    │   ├── components/
    │   │   ├── FeaturedBanner.ets
    │   │   ├── FeaturedStrip.ets
    │   │   ├── GalleryFeed.ets
    │   │   └── GameCard.ets
    │   ├── models/Game.ets
    │   ├── data/GameData.ets
    │   └── entryability/EntryAbility.ets
    └── resources/base/media/game_*.svg
```

## 构建与运行

以下命令在个人项目根目录中配置了相关CLI工具封装脚本，通过相关脚本运行。

```bash
bash ../scripts/build.sh --project Week2Practice --mode debug
bash ../scripts/lint.sh --project Week2Practice
```

启动并解锁模拟器后安装运行：

```bash
bash ../scripts/emulator.sh start Phone26 --background
bash ../scripts/emulator.sh unlock Phone26 5555
bash ../scripts/install-hap.sh --project Week2Practice --target 127.0.0.1:5555
bash ../scripts/run-app.sh --project Week2Practice --target 127.0.0.1:5555
```

Linux 模拟器可以直接安装 Debug 未签名 HAP，真机调试需要配置签名。

## 素材

当前 16 张封面位于 `entry/src/main/resources/base/media/game_*.svg`，为本地原创矢量插画。替换封面时保持资源引用与 `GameData.ets` 中的 `coverRatio`（宽/高）一致；若更换文件名，同步修改 `cover: $r('app.media.xxx')`。

## 项目文档

- [需求与架构](REQUIREMENTS.md)
- [测试记录](TESTCASE.md)
- [变更记录](CHANGELOG.md)
