# Game Gallery 需求与架构

## 产品目标与范围

Game Gallery 是用于练习 ArkUI 基础组件综合运用的单页 Demo。主题为游戏作品瀑布流展厅，内容为本地静态模拟数据与本地图片资源，目标是交付可运行的单页展示，不扩展为完整应用。

### 包含

- 顶部的 Game Gallery 标题与「探索校园独立游戏」说明。
- 主推作品宣传横幅。
- 可横向滚动的 6 个精选作品。
- 16 个作品的「全部作品」双列瀑布流。
- 页面纵向连续滚动、精选区横向滚动、作品区标题原生吸顶与解除吸附。

### 不包含

收藏、筛选、页面跳转、搜索、网络请求、轮播定时器、业务状态管理、Controller、ViewModel、Service、Repository、全局 Store、自定义滚动状态机或偏移量算法。

## 界面与交互

- **整体**：深色展厅主题，页面背景 `#071A2A`，卡片背景 `#102A3D`，主文字 `#F3F8FA`，辅助文字 `#9DB8CA`，强调色 `#63D9CD` 与 `#F2B880`。系统状态栏与底部区域使用同一背景色。
- **编辑精选**：圆角大图展示 `FEATURED_GAME`（当前为《雾港回声》），叠加渐变、标题、标语与工作室。
- **本周精选**：`FeaturedStrip` 使用 `Scroll` 左右滑动，`ForEach` 渲染 `FEATURED_GAMES`（前 6 个作品）。
- **全部作品**：作品区标题与数量胶囊为目标高度 48vp 的组头；下方两列等宽瀑布流显示全部 16 个作品（`LazyForEach`）。
- **纵向滚动**：在精选区或作品卡片上滑均可连续滚动页面；组头到达列表顶部后吸附。向下滚动时作品先返回第一项，再解除吸附恢复顶部精选区。
- **卡片**：封面按 `coverRatio` 展示，下面为标题、标语和工作室；卡片高度由封面比例和两行文案决定，形成双列错落。

## 工程结构与职责

实际目录（`entry/src/main/ets/`）：

```text
pages/Index.ets
components/FeaturedBanner.ets
components/FeaturedStrip.ets
components/GalleryFeed.ets
components/GameCard.ets
models/Game.ets
data/GameData.ets
entryability/EntryAbility.ets
```

| 模块 | 职责 |
| --- | --- |
| `models/Game.ets` | `Game` 数据结构：`id`、`title`、`tagline`、`studio`、`cover`、`coverRatio`。不依赖 UI 或具体数据源。 |
| `data/GameData.ets` | 提供 16 条本地静态 `GAMES`，派生 `FEATURED_GAME` 与 `FEATURED_GAMES`。 |
| `pages/Index.ets` | 唯一页面组合入口：`List` 依次放入标题、横幅、精选横条和 `GalleryFeed`。只做布局组合与数据传递，无业务状态。 |
| `components/FeaturedBanner.ets` | 单张精选横幅展示，接收 `game: Game`。 |
| `components/FeaturedStrip.ets` | 横向 `Scroll → Row → ForEach` 展示精选作品列表，接收 `games: Game[]`。 |
| `components/GalleryFeed.ets` | 封装 `ListItemGroup`、吸顶组头、`WaterFlow` 以及为 `LazyForEach` 适配的私有只读 `GameDataSource (IDataSource)`。 |
| `components/GameCard.ets` | 单个作品卡片展示；由 `FlowItem` 承载并保持两列列宽约束。 |
| `entryability/EntryAbility.ets` | 加载 `pages/Index`，在内容加载完成后设置窗口背景与状态栏/导航栏样式。 |

### 数据流

```text
Resources（game_*.svg） + Models（Game）
              ↓
       Data（GAMES 16 条及精选派生）
              ↓
       Pages（Index 组合与传参）
              ↓
 Components（Banner / Strip / GalleryFeed / Card）
```

组件不直接读取 `GameData`；`GalleryFeed` 将传入的 `Game[]` 适配为只读数据源供 `LazyForEach` 使用，没有引入可写业务状态。

### 滚动与吸顶实现

- `Index` 的外层 `List` 是页面纵向滚动主体，`List({ space: 16 })` 承载三个前置 `ListItem` 与 `GalleryFeed`。
- `Index` 的 `List` 设置 `.sticky(StickyStyle.Header)`；`GalleryFeed` 根节点为 `ListItemGroup({ header: this.galleryHeader })`，组头高度 48vp（常量 `HEADER_HEIGHT`）。
- 组内 `ListItem` 中放置 `WaterFlow`，两列 `1fr 1fr`、行列间距 12vp，高度为 `calc(100% - 48vp)`，采用 `LazyForEach`。
- `WaterFlow.nestedScroll`：向上 `scrollForward: PARENT_FIRST`，先让外层 `List` 滚到组头吸顶，再滚动作品；向下 `scrollBackward: SELF_FIRST`，先让作品回到首项，再让外层 `List` 恢复精选区。
- 非交互组头设置 `HitTestMode.BLOCK_DESCENDANTS`；`WaterFlow` 及其直属 `ListItem` 使用静态 `responseRegion` 将响应区域向组头方向扩展 48vp，使从组头开始的下拉同样经由 `WaterFlow` 的嵌套滚动。组头目前没有按钮或点击操作；以后若增加交互控件，需要重新设计该响应区域。

### 素材说明

16 个封面是本地原创 SVG 插画（`resources/base/media/game_*.svg`）。每个资源的实际宽高比与 `GameData.ets` 中的 `coverRatio` 一致。替换正式素材时保持资源名与引用或同步修改 `GameData.ets`，并更新对应 `coverRatio`。

## 验收标准

- [x] 单页正确展示标题、精选横幅、横向精选与 16 个作品。
- [x] 作品数据与 UI 组件分离，使用 `models` / `data` / `components` / `pages` 轻量分层。
- [x] 16 个作品由 `LazyForEach` 渲染，双列瀑布流存在不同卡片高度。
- [x] 精选区域可横向滑动，页面可连续纵向滚动。
- [x] 「全部作品」组头正确原生吸顶与解除吸附，从组头下拉仍保持协调。
- [x] 最后一项卡片可完整显示。
- [x] 不引入额外业务状态、网络、路由、定时器或偏移量算法。
- [x] Debug HAP 构建、安装运行及主要交互实测通过；详见 `TESTCASE.md`。
