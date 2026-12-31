# Notes

## 布局选型与使用场景

### 布局容器怎么选

| 需求 | 首选 | 典型场景 |
|---|---|---|
| 垂直排列子组件，整体居中 | `Column` | 表单、卡片内容、登录页 |
| 水平排列子组件 | `Row` | 顶部栏、按钮组、标题加返回按钮 |
| 多组件层叠在一起 | `Stack` | 图片上叠加文字、角标、悬浮按钮 |
| 组件之间有复杂锚点关系 | `RelativeContainer` | 按钮对齐某个标题，多个组件互相约束 |
| 自动换行、弹性伸缩 | `Flex` | 标签流、多行按钮、响应式布局 |
| 简单垂直布局 | `Column` 优先 | 不要为了简单居中引入 RelativeContainer |

### 对齐与位置怎么选

- 整体居中：`Column` 用 `justifyContent(FlexAlign.Center)` 和 `alignItems(HorizontalAlign.Center)`。
- 两端排列：`Row` 用 `justifyContent(FlexAlign.SpaceBetween)`，或中间放 `Blank()`。
- 平分空间：子组件用 `.layoutWeight(1)`。
- 小范围微调：优先 `.margin()`，不要先写坐标。
- 绝对定位：`.position({ x, y })`，适合悬浮元素，不适合普通页面主布局。
- 视觉偏移：`.offset({ x, y })`，仍保留原布局占位。
- 层叠覆盖：`Stack` + `Alignment`，必要时 `.zIndex(n)` 控制层级。
- 相对锚定：`RelativeContainer` + `.alignRules({...})`，未设置规则时组件默认左上角。

### 常见坑

- 写了 `justifyContent(FlexAlign.Center)` 但没有效果：容器可能没有 `width('100%')` / `height('100%')`。
- `RelativeContainer` 子组件没写 `alignRules`：默认左上角。
- 按钮高度用百分比且字号很大：文字容易溢出，按钮高度建议固定为 48 或 56。
- 用 `position` 写死坐标：换设备尺寸容易错位。
- 普通上下或左右布局用 `RelativeContainer`：结构会复杂，优先 `Column` / `Row`。

## 背景设置

- 最佳场景: 页面底色、容器卡片底色、图片背景、按钮背景、区域区分。
- 常用属性: `.backgroundColor(...)`、`.backgroundImage(...)`、`.backgroundImageSize(...)`、`.backgroundImagePosition(...)`。
- 背景图重复: `ImageRepeat.NoRepeat`、`ImageRepeat.X`、`ImageRepeat.Y`、`ImageRepeat.XY`。
- 背景图尺寸: `ImageSize.Cover`、`ImageSize.Contain`、`ImageSize.Auto`、`ImageSize.FILL`。
- 背景图常用于 Banner、页面装饰、卡片纹理；普通纯色背景优先用 `.backgroundColor(...)`。
- `backgroundImage` 适合静态装饰图；动态内容仍应使用 `Image` 组件。

文档: [背景设置](https://developer.huawei.com/consumer/cn/doc/harmonyos-references/ts-universal-attributes-background)

```ts
Row()
  .width('90%')
  .height(150)
  // $r('app.media.image') 需要替换为开发者所需的图像资源文件。
  .backgroundImage($r('app.media.image'), ImageRepeat.NoRepeat)
  .backgroundImageSize({ width: 1000, height: 500 })
  .border({ width: 1 })
```

## 布局：对齐与位置
- 文档: [尺寸设置](https://developer.huawei.com/consumer/cn/doc/harmonyos-references/ts-universal-attributes-size) / [位置设置](https://developer.huawei.com/consumer/cn/doc/harmonyos-references/ts-universal-attributes-location)
- 尺寸: `.width('100%')`、`.height(48)`、`.size({ width, height })`、`.constraintSize({ minWidth, maxWidth, minHeight, maxHeight })`
- 间距: `.margin({ top: 8 })` 外间距；`.padding({ left: 12 })` 内间距
- 弹性: `.layoutWeight(1)` 占主轴剩余空间；`.flexGrow(1)`、`.flexShrink(1)`、`.alignSelf(ItemAlign.Center)`
- 定位: `.position({ x, y })` 相对父内容区左上角绝对定位（Row/Column/Flex 中不占布局空间）；`.offset({ x, y })` 相对自身原位置偏移（保留原占位）；`.markAnchor({ x: '50%', y: '50%' })` 定位锚点，常配 position
- 对齐: `.align(Alignment.Center)` 设置绘制区子组件对齐（Stack 中等价 alignContent；Text 中等价 textAlign）；`.alignRules(...)` 仅 RelativeContainer 生效
- 层级: `.zIndex(1)`，数值越大越靠上

## Column / Row 线性布局

- 最佳场景：垂直排列（Column）、水平排列（Row）、按钮组、顶部栏、列表项内部结构。
- 垂直布局使用 `Column`；水平布局使用 `Row`；不要用 `RelativeContainer` 解决简单上下排列。
- `Column({ space: 12 })` 控制垂直间距；`Row({ space: 12 })` 控制水平间距。
- Column 主轴是垂直方向，Row 主轴是水平方向。
- `justifyContent` 控制主轴排列，`alignItems` 控制交叉轴对齐。
- `justifyContent` 为 `SpaceBetween`、`SpaceAround`、`SpaceEvenly` 时，`space` 不生效。
- `Blank()` 适合把后面的内容推到另一端；`.layoutWeight(1)` 适合让多个子组件平分剩余空间。
- `.reverse(true)` 可以反转排列顺序，但通常少用。

文档:

- [Column](https://developer.huawei.com/consumer/cn/doc/harmonyos-references/ts-container-column)
- [Row](https://developer.huawei.com/consumer/cn/doc/harmonyos-references/ts-container-row)
- [线性布局指南](https://developer.huawei.com/consumer/cn/doc/harmonyos-guides/arkts-layout-development-linear)

```ts
Column({ space: 12 }) {
  Text('Hello')
  Button('Next')
}
.width('100%')
.height('100%')
.justifyContent(FlexAlign.Center)
.alignItems(HorizontalAlign.Center)
```

## Stack 层叠布局

- 最佳场景：图片上叠加文字、角标、悬浮按钮、遮罩层、提示层。
- 后声明的子组件会覆盖先声明的子组件。
- 使用 `Stack({ alignContent: Alignment.Center })` 统一设置子组件对齐。
- 某个子组件需要单独覆盖或层级调整时，使用 `.zIndex(n)`。
- 层叠元素需要绝对定位时，配合 `.position()` 或 `.offset()`。

文档: [Stack](https://developer.huawei.com/consumer/cn/doc/harmonyos-references/ts-container-stack)

```ts
Stack({ alignContent: Alignment.BottomEnd }) {
  Image($r('app.media.logo'))
    .width('100%')
    .height(160)
  Text('NEW')
    .backgroundColor('#E84026')
    .fontColor(Color.White)
}
```

## RelativeContainer 相对布局

- 最佳场景：多个组件之间存在复杂锚点关系，例如按钮始终在标题下方，卡片在某个参考组件右侧。
- 普通上下排列或居中布局不要优先使用 `RelativeContainer`，`Column` 更直观。
- 子组件使用 `.alignRules({...})` 指定相对位置。
- `__container__` 表示父容器锚点。
- 锚定其他兄弟组件时，被锚定的组件必须设置唯一 `.id('x')`。
- 未设置 `alignRules` 的子组件默认位于左上角，这是按钮跑到左上角的常见原因。
- 复杂能力：`.chainMode(...)` 链式分布、`.guideLine([...])` 辅助线、`.barrier([...])` 屏障。

文档: [RelativeContainer](https://developer.huawei.com/consumer/cn/doc/harmonyos-references/ts-container-relativecontainer)

```ts
RelativeContainer() {
  Text('标题')
    .id('title')
  Button('Next')
    .alignRules({
      top: { anchor: 'title', align: VerticalAlign.Bottom },
      middle: { anchor: 'title', align: HorizontalAlign.Center }
    })
}
.width('100%')
.height('100%')
```

## Flex 弹性布局

- 最佳场景：需要换行、弹性伸缩、多行标签、响应式排列。
- 普通固定方向排列优先 `Column` / `Row`，复杂多行自适应再用 `Flex`。
- `direction` 控制主轴方向，`wrap` 控制是否换行。
- `justifyContent` 控制主轴分布，`alignItems` 控制单行交叉轴对齐。
- `alignContent` 控制多行整体在交叉轴方向的分布。
- `.space({ main, cross })` 设置主轴和交叉轴间距；`cross` 仅在 `Wrap` / `WrapReverse` 下生效。

文档: [Flex](https://developer.huawei.com/consumer/cn/doc/harmonyos-references/ts-container-flex)

```ts
Flex({
  direction: FlexDirection.Row,
  wrap: FlexWrap.Wrap,
  justifyContent: FlexAlign.Start,
  alignItems: ItemAlign.Center
}) {
  Text('标签 1')
  Text('标签 2')
  Text('标签 3')
}
```

## Text

- 最佳场景：标题、正文、说明文字、状态文字、按钮内文字、列表项文本。
- 基础样式：`fontSize`、`fontWeight`、`fontColor`、`fontFamily`、`fontStyle`。
- 文本对齐：`textAlign` 控制水平方向；`textVerticalAlign` / `textContentAlign` 控制垂直方向，常配合宽度使用。
- 截断：`maxLines` + `textOverflow({ overflow: TextOverflow.Ellipsis })`，必要时配合 `.width()` 或布局约束。
- 多行文本：使用 `lineHeight`、`lineSpacing`、`letterSpacing` 调整阅读密度。
- 跑马灯：`TextOverflow.MARQUEE` + `marqueeOptions({...})`，适合超长标题滚动展示。
- 装饰效果：`decoration` 下划线/删除线，`textShadow` 阴影，`textCase` 大小写，`shaderStyle` 渐变着色。
- 复制选择：`copyOption` 控制复制范围，`textSelectable` 控制是否可选择。
- 数据识别：`enableDataDetector` + `dataDetectorConfig` 识别链接、电话等内容。
- 隐私敏感文本：`privacySensitive(true)`。

文档: [Text](https://developer.huawei.com/consumer/cn/doc/harmonyos-references/ts-basic-components-text)

```ts
Text('长标题内容')
  .fontSize(24)
  .fontWeight(FontWeight.Bold)
  .fontColor('#182431')
  .width('100%')
  .maxLines(1)
  .textOverflow({ overflow: TextOverflow.Ellipsis })
```

## Image

- 最佳场景：Banner、头像、图标、缩略图、背景图、封面图、占位图。
- 本地资源放 `entry/src/main/resources/base/media/`，代码使用 `$r('app.media.logo')`，资源名不带扩展名。
- 网络图片需要权限，第二周练习优先使用本地图片。
- 填充效果：`Cover` 铺满裁剪，`Contain` 完整显示，`Fill` 拉伸变形，`ScaleDown` 只缩小不放大，`None` 原始尺寸。
- 圆角和背景属于通用样式，不是 Image 专属，例如 `.borderRadius()`、`.backgroundColor()`、`.border()`。
- 加载体验：`alt` 设置占位图，`onFinish` / `onError` 处理加载完成和失败。
- 性能优化：`syncLoad(true)` 适合小图同步加载；`.sourceSize({ width, height })` 控制解码尺寸；`interpolation` 调整插值质量。
- 图标着色：SVG 可用 `fillColor` 或 `renderMode(ImageRenderMode.Template)`。
- 九宫格拉伸：`.resizable(...)` 适合可拉伸背景图。

文档:

- [Image](https://developer.huawei.com/consumer/cn/doc/harmonyos-references/ts-basic-components-image)
- [显示图片指南](https://developer.huawei.com/consumer/cn/doc/harmonyos-guides/arkts-graphics-display)
- [资源分类与访问](https://developer.huawei.com/consumer/cn/doc/harmonyos-guides/resource-categories-and-access)

```ts
Image($r('app.media.logo'))
  .width('100%')
  .height(160)
  .objectFit(ImageFit.Cover)
  .borderRadius(16)
  .alt($r('app.media.placeholder'))
  .onError((err: ImageError) => {
    console.error(`Image load failed. Code is ${err.code}, message is ${err.message}`);
  })
```

## 状态与渲染控制选型

| 场景 | 首选 | 原因 |
|---|---|---|
| 组件内部可变数据 | `@State` | 状态变化自动刷新 UI |
| 不变的数据 | 普通成员变量 | 不需要响应式刷新 |
| 显示或隐藏一块区域 | `if/else` | 条件变化时销毁旧分支、创建新分支 |
| 普通数组循环 | `ForEach` | 写法简单，适合小中型列表 |
| 长列表、大量数据、分页加载 | `LazyForEach` | 只创建可见区域和缓存区域组件 |
| 复杂列表项复用、多套模板 | `Repeat` | 支持组件复用和模板能力 |

### @State

- 最佳场景：计数器、开关、选中项、输入内容、当前列表数据、加载状态。
- 状态变量声明时初始化，例如 `@State count: number = 0;`。
- 在事件回调或方法里修改状态，不要在 `build()` 中修改应用状态。
- 普通成员变量变化不会自动刷新 UI。
- 第二周先掌握 `number`、`string`、`boolean`、简单数组。
- 数组常用修改：整体赋值 `this.items = [...]`、`push`、`splice`。
- 父子组件传值和深层对象观测见[组件状态管理](#组件状态管理v1--v2)。

文档: [@State 装饰器](https://developer.huawei.com/consumer/cn/doc/harmonyos-guides/arkts-state)

```ts
@State count: number = 0;

Button('+1')
  .onClick(() => {
    this.count++;
  })
```

### if / else 条件渲染

- 最佳场景：空状态、加载中、加载失败、登录前后、权限判断、不同状态下组件结构明显不同。
- `build()` 中不能用 `switch`，使用 `if` / `else if` / `else`。
- 分支必须创建组件，不能写空分支。
- 条件分支切换会销毁旧组件、创建新组件，分支内状态通常不会保留。
- 只是隐藏但仍想保留组件实例和状态时，了解 `visibility`：`Visible` 可见，`Hidden` 隐藏但保留占位，`None` 隐藏且不占位。

文档: [if/else：条件渲染](https://developer.huawei.com/consumer/cn/doc/harmonyos-guides/arkts-rendering-control-ifelse)

```ts
if (this.items.length === 0) {
  Text('暂无数据')
} else {
  Text(`共 ${this.items.length} 项`)
}
```

### ForEach

- 最佳场景：几十项以内、需要一次性全部渲染的普通列表、网格、动态数组。
- 第三个参数 `keyGenerator` 强烈建议始终写，返回唯一且稳定的 key。
- 对象列表优先用 `item.id` 作为 key，不要优先用 index。
- 在 `List` 中，`ForEach` 第一层生成 `ListItem`；在 `Grid` 中，第一层生成 `GridItem`。
- `ForEach` 不能作为 `build()` 的根节点，必须放在容器组件内。
- 大量数据、长列表、分页加载不要优先用 `ForEach`，考虑 `LazyForEach`。

文档: [ForEach：循环渲染](https://developer.huawei.com/consumer/cn/doc/harmonyos-guides/arkts-rendering-control-foreach)

```ts
ForEach(
  this.items,
  (item: string) => {
    Text(item)
      .fontSize(18)
  },
  (item: string) => item
)
```

### LazyForEach

- 最佳场景：长列表、大量数据、网络分页、下拉加载更多、性能敏感滚动容器。
- 常配合 `List`、`Grid`、`Swiper`、`WaterFlow` 使用。
- 需要实现 `IDataSource` 的数据源，通过 `totalCount`、`getData`、`registerDataChangeListener`、`unregisterDataChangeListener` 提供数据。
- 数据增删后，需要通过 `DataChangeListener` 通知界面更新。
- 少量数据不要使用，数据源管理复杂度不划算。

文档: [LazyForEach：数据懒加载](https://developer.huawei.com/consumer/cn/doc/harmonyos-guides/arkts-rendering-control-lazyforeach)

```ts
LazyForEach(
  this.dataSource,
  (item: string) => {
    ListItem() {
      Text(item)
    }
  },
  (item: string) => item
)
```

### Repeat

- 最佳场景：复杂列表项复用、多套 item 模板、长列表性能优化。
- 第二周先知道用途，普通 Demo 用 `ForEach` 即可。
- `.template(...)` + `.templateId(...)` 支持多套模板。
- `.virtualScroll(...)` 用于虚拟滚动和大数据量场景。

文档: [Repeat：可复用的循环渲染](https://developer.huawei.com/consumer/cn/doc/harmonyos-guides/arkts-new-rendering-control-repeat)

```ts
Repeat<string>(this.items)
  .each((ri: RepeatItem<string>) => {
    Text(`${ri.index + 1}. ${ri.item}`)
  })
  .key((item: string, index: number) => item)
```

### 常见坑

- 改了普通成员变量，页面没刷新：需要驱动 UI 的变量加 `@State`。
- 在 `build()` 中修改状态：修改逻辑放到事件回调或方法里。
- `ForEach` 不写第三个参数：简单数组可能能跑，对象数组容易运行时报错。
- 用 index 作为动态列表 key：删除、插入、排序后可能造成状态错乱。
- 在 `List` / `Grid` 中直接生成错误组件：`List` 要包 `ListItem`，`Grid` 要包 `GridItem`。
- 第二周重点：`@State` + `ForEach` + `if/else`；`LazyForEach` 和 `Repeat` 先了解适用场景。

## 滚动展示容器选型：List / Grid / WaterFlow

### 判断原则

- 先判断布局形态，再判断交互能力：一维线性列表用 `List`，二维规则网格用 `Grid`，多列错落瀑布流用 `WaterFlow`。
- 官方文档：`List` 适合单列和多列等宽场景；每列等宽且不需要跨行跨列时，相比 `Grid`、`WaterFlow` 更推荐 `List`。
- 需要分组吸顶、列表项横滑、分割线、完整拖拽排序时，优先 `List`。
- 需要跨行跨列、列宽不等、固定行列不滚动（计算器、日历、九宫格入口）时，优先 `Grid`。
- 多列且每项高度或宽度不一致、需要错落排列（图片流、商品推荐）时，优先 `WaterFlow`。
- 页面同时存在网格入口、线性列表、瀑布流推荐等混合区块时：外层用 `Scroll` / `List` 组合多个容器；若数据源能统一，可用 `WaterFlow` + `WaterFlowSections` 在同一容器内切换不同列数。
- 圆形屏幕的弧形列表场景使用 `ArcList`，不是 `List` / `Grid` / `WaterFlow`。

### 能力对比

| 能力 | List | Grid | WaterFlow |
|---|---|---|---|
| 滚动通用能力 | 支持 | 支持 | 支持 |
| 子组件 | `ListItem` / `ListItemGroup` | `GridItem` | `FlowItem` |
| 项目分组 | `ListItemGroup` | `GridLayoutOptions` | `WaterFlowSections` |
| 指定项目吸顶 | 支持（`sticky`） | 不支持 | 不支持 |
| 项目横滑 | 支持（`swipeAction`） | 不支持 | 不支持 |
| 项目分割线 | 支持（`divider`） | 不支持 | 不支持 |
| 拖拽排序 | 完整支持，含内置动画和拖到边缘自动滚动 | 仅所有项占 1 行 1 列时支持内置动画，不支持边缘自动滚动 | 不支持编辑模式和子元素拖动 |
| 跨行跨列 | 不支持 | 支持（`GridLayoutOptions`） | 不支持 |
| 等宽多列 | 支持（`lanes`） | 支持（`columnsTemplate`） | 支持（`columnsTemplate`） |
| 不等宽列 | 不支持 | 支持 | 一般等宽 |
| 每项高度不一致 | 可按顺序排列，但不会自动补最短列 | 同一行对齐 | 支持，自动放入最短列/行 |
| 选中图格 | 不支持 | 支持 `selected` / `onSelect` | 不支持 |

### 快速判断流程

```text
需要滚动展示一组数据吗？
├── 否 → Column / Row / Stack 等普通布局
└── 是 → 看布局形态
    ├── 单列或等宽多列、需要分组/吸顶/横滑/拖拽 → List
    ├── 二维规则网格、跨行跨列、固定行列 → Grid
    ├── 多列错落、高度不一 → WaterFlow
    └── 外层多种布局混合 → Scroll / List 嵌套 Grid / WaterFlow，或 WaterFlow + sections
```

### List 关键点

- 最佳场景：设置页、通讯录、聊天记录、订单列表、横向卡片列表、等宽多列列表。
- 垂直布局默认主轴为 `Axis.Vertical`，横向使用 `.listDirection(Axis.Horizontal)`。
- 等宽多列使用 `.lanes(2)` 或 `.lanes({ minLength, maxLength })`，可结合断点做多设备适配。
- 分组使用 `ListItemGroup`，配合 `.sticky(...)` 实现分组吸顶。
- 常见增强：`swipeAction` 横滑操作、`divider` 分割线、`chainAnimation` 链式动画、`scrollSnapAlign` 滚动吸附、`stackFromEnd` 底部插入自动上滚。
- 拖拽排序：`onItemDragStart`、`onItemDragMove`、`onItemDrop` 等，List 的拖拽能力最完整。
- `ListItem` 只能包含一个子组件，多个元素需在内部再包 `Row` / `Column`。

文档：

- [列表与网格概述](https://developer.huawei.com/consumer/cn/doc/harmonyos-guides/arkts-list-grid-development-overview)
- [创建列表 (List)](https://developer.huawei.com/consumer/cn/doc/harmonyos-guides/arkts-layout-development-create-list)
- [List API](https://developer.huawei.com/consumer/cn/doc/harmonyos-references/ts-container-list)

### Grid 关键点

- 最佳场景：九宫格入口、日历、计算器按键、固定行列面板、需要严格对齐的网格。
- `rowsTemplate` 和 `columnsTemplate` 用 `fr` 等占比单位控制行列，例如 `'1fr 2fr 1fr'`。
- 同时设置行列模板时只展示固定范围且不可滚动（计算器键盘推荐这种）。
- 只设置 `columnsTemplate` 时纵向滚动；只设置 `rowsTemplate` 时横向滚动。
- 跨行跨列通过 `GridLayoutOptions`：`irregularIndexes`、`onGetIrregularSizeByIndex`、`onGetRectByIndex`。
- 未同时设置行列模板时可用 `layoutDirection`、`maxCount`、`minCount`、`cellLength` 控制排列。
- 限制：不支持吸顶、横滑、分割线；拖拽排序仅在规则 1×1 网格下支持且无边缘自动滚动。

文档：

- [创建网格 (Grid/GridItem)](https://developer.huawei.com/consumer/cn/doc/harmonyos-guides/arkts-layout-development-create-grid)
- [Grid API](https://developer.huawei.com/consumer/cn/doc/harmonyos-references/ts-container-grid)

### WaterFlow 关键点

- 最佳场景：图片画廊、商品推荐、内容信息流等每项尺寸不一致的多列错落布局。
- 子组件只能用 `FlowItem` 或自定义组件（自定义组件建议顶层用 `FlowItem`）。
- 布局算法：纵向时每项放入当前累计高度最小的列，横向时放入累计宽度最小的行；高度/宽度相同优先最左列或最上行，RTL 下优先最右列。
- 基础属性：`columnsTemplate` / `rowsTemplate`、`layoutDirection`、`columnsGap` / `rowsGap`、`itemConstraintSize`、`cachedCount`、`footer`。
- `columnsTemplate('repeat(auto-fill, 160)')` 可按列宽自动计算列数；较新 API 也支持 `ItemFillPolicy` 按断点决定列数。
- `layoutMode`：默认 `ALWAYS_TOP_DOWN` 适合固定列数；`SLIDING_WINDOW` 适合动态列数、大数据量、屏幕旋转等，跳转更快但远距离跳转回滑后布局可能略有差异。
- 性能：优先 `LazyForEach` 或 `Repeat`，配合 `cachedCount`；尽量保持 FlowItem 主轴尺寸稳定，避免高度异步变化导致重新布局和位置跳动；分组布局可用 `onGetItemMainSizeByIndex` 提前返回高度。
- 分组混合布局（API 12+）：`WaterFlow({ sections })` + `WaterFlowSections` + `SectionOptions`，可分别设置 `itemsCount`、`crossCount`、分组间距、`margin`、`onGetItemMainSizeByIndex`。
- 分组硬约束：所有分组的 `itemsCount` 之和必须等于瀑布流实际子组件总数；使用 `sections` 时忽略 `columnsTemplate` / `rowsTemplate`；不能单独设置 `footer`，可用最后一个分组充当尾部；增删数据后必须同步更新对应分组的 `itemsCount`。
- 限制：不支持编辑模式和子元素拖动（不能替代 List 做拖拽排序）、不支持 `swipeAction` 横滑、不支持吸顶；子组件 `visibility` 为 `None` 时仍占间距。

文档：

- [创建瀑布流 (WaterFlow)](https://developer.huawei.com/consumer/cn/doc/harmonyos-guides/arkts-layout-development-create-waterflow)
- [WaterFlow API](https://developer.huawei.com/consumer/cn/doc/harmonyos-references/ts-container-waterflow)

### LazyForEach 与滚动容器的配合判断

- 小中型数据用 `ForEach`；大量数据、长列表、分页加载用 `LazyForEach` 或 `Repeat`。
- 支持懒加载的容器：`List`、`ListItemGroup`、`Grid`、`Swiper`、`WaterFlow`。
- 子项对应关系：`List` → `ListItem`，`Grid` → `GridItem`，`WaterFlow` → `FlowItem`。
- `LazyForEach` 数据源需实现 `IDataSource`：`totalCount`、`getData`、`registerDataChangeListener`、`unregisterDataChangeListener`。
- 第三个参数 key 必须唯一且稳定：对象列表优先用 `item.id`，不要用 index，也不要随意用包含全部字段的 `JSON.stringify(item)`（字段变化会导致 key 变化）。
- 数据增删改后通过 `DataChangeListener` 通知框架；替换整个数据源对象不会自动通知，推荐更新原数据源并调用通知方法。
- 动态生成 FlowItem 时，若影响主轴高度的数据变化，要同步通知数据变化，否则可能复用旧节点导致布局不一致。

### 滚动容器常见坑

- 在 `List` / `Grid` / `WaterFlow` 中生成错误类型的子组件，必须分别包 `ListItem` / `GridItem` / `FlowItem`。
- 需要吸顶、左滑删除、分割线、拖拽排序时误选 `Grid` 或 `WaterFlow`，这些能力只有 `List` 完整支持。
- `Grid` 同时设置行列模板后不能滚动，误以为内容被吞掉。
- 等宽多列且无需跨行跨列时直接上 `Grid` 或 `WaterFlow`，结构更重，文档更推荐 `List + lanes`。
- `WaterFlow` 的 `sections` 分组 `itemsCount` 总和与数据源总数不一致，可能布局异常或空白。
- `WaterFlow` 图片加载后高度变化导致界面跳动，应固定宽高、占位或使用 `onGetItemMainSizeByIndex`。
- `LazyForEach` 用 index 或不稳定 key，插入、删除、排序后出现状态错乱。

## 组件状态管理：V1 / V2

### 状态管理怎么选

- 最佳场景：计数、输入内容、收藏标记等变化后需要更新界面的数据。组件自己用的状态留在组件内，多个组件共同使用时提升到最近的共同父组件或页面 ViewModel。
- 先找出状态的所有者，再看数据怎么传。显示组件读取父组件传入的数据，交互组件通过回调报告动作。需要让子组件直接编辑同一份状态时，再使用双向绑定。
- 界面刷新要看两个地方。一是变化的值有没有被观察，二是界面有没有读取这个值。在事件回调里更新状态，`build()` 根据状态描述界面。

| 场景 | V1 | V2 |
|---|---|---|
| 自定义组件 | `@Component` | `@ComponentV2` |
| 组件拥有、变化后要刷新界面的值 | `@State`，可从父组件初始化 | `@Local`，组件内部初始化和管理 |
| 父组件向子组件传展示值 | `@Prop` 单向同步，子组件局部修改不回写 | `@Param` 接收父组件输入，子组件不能给该属性重新赋值 |
| 子组件更新父状态 | `@Link` 双向同步，例如父组件传入 `$snapshot` | `@Event` 上报修改请求，父组件更新状态，再通过 `@Param` 下发 |
| 观察对象字段 | `@Observed` 配合 `@ObjectLink` 观察子组件接收的对象，`@Track` 标记需要精确跟踪的字段 | `@ObservedV2` 标记类，`@Trace` 标记需要观测的字段 |

文档

- [状态管理概述](https://developer.huawei.com/consumer/cn/doc/HarmonyOS-Guides/arkts-state-management-overview/)
- [状态管理 V1 到 V2 迁移指导](https://developer.huawei.com/consumer/cn/doc/harmonyos-guides/arkts-v1-v2-migration/)

### @Prop 与 @Link

- `@Prop` 适合只需要接收展示值的组件。子组件的局部修改留在子组件，父值下一次更新会重新同步。
- `@Link` 适合需要编辑同一份状态的组件。父组件通过 `$变量名` 建立绑定，子组件赋值后父组件和读取该状态的其他组件一起更新。
- V2 子组件用 `@Param` 接收父值，用 `@Event` 报告动作，在父组件的回调中写入状态。

文档

- [@Prop 装饰器](https://developer.huawei.com/consumer/cn/doc/harmonyos-guides/arkts-prop)
- [@Link 装饰器](https://developer.huawei.com/consumer/cn/doc/harmonyos-guides/arkts-link)

### 对象观测

- 整体替换和内部修改要分开看。页面给 `@State` 或 `@Local` 重新赋一个快照，可以观察到引用变化。保留原引用并修改深层字段时，要按当前版本单独配置对象观测。
- `@ObjectLink` 可以修改所绑定对象的属性，整个引用由父组件替换。V2 的 `@Param` 传对象时可能共享引用，仍应由所有者处理修改，避免父子组件分别写同一个业务字段。

### 常见坑

- 子组件改了 `@Prop`，父组件没有变化。需要回写时用 `@Link`，也可以通过回调交给父组件修改。
- 只给外层对象加了装饰器，修改内层字段后页面没有刷新。先确定 UI 读到的字段，再检查该层对象的观测。

## 集合选型与渲染：Array / Map / Set

### Array / Map / Set 怎么选

| 数据结构 | 最佳场景 | 常用操作 |
|---|---|---|
| `Array` | 有顺序、按位置读写、需要循环渲染的列表 | `items[index]`、`push`、`splice` |
| `Map` | 通过 ID 查找条目，或记录 ID 对应的数量、状态 | `get`、`set`、`has`、`delete` |
| `Set` | 去重或判断某个值是否已选中，例如收藏 ID | `add`、`has`、`delete`、`clear` |

### Set 转数组后用 ForEach 渲染

- `Set.values()` 返回值的迭代器，`Array.from()` 消费迭代器并生成数组，再交给 `ForEach`。
- `Set.entries()` 返回 `[value, value]`，所以示例用 `item[0]` 取值。只渲染 Set 里的元素时，直接用 `Array.from(this.selectedIds.values())` 更清楚。`Map.entries()` 的两个位置分别是 key 和 value。
- 保留 Set 负责查重和选中判断，在渲染时生成数组。列表 key 用元素值或稳定 ID，删除元素后其他项的 key 仍然一致。

文档

- [@State 装饰器](https://developer.huawei.com/consumer/cn/doc/harmonyos-guides/arkts-state)
- [ForEach 循环渲染](https://developer.huawei.com/consumer/cn/doc/harmonyos-guides/arkts-rendering-control-foreach)

```ts
ForEach(Array.from(this.selectedIds.values()), (id: number) => {
  Text(id.toString())
}, (id: number) => id.toString())
```

## 资源引用与字符串转换

- `$r('app.string.xxx')` 返回资源引用。`Text` 可以直接接收这个引用，拼接、查找等字符串操作需要先拿到解析后的文本。
- 华为待办示例在 `aboutToAppear()` 中遍历 `planList`，用示例的 `resource.resourceToString()` 将每个资源引用解析为字符串，供后续逻辑使用。`as Resource` 只是类型断言，真正解析发生在转换函数里。
- 组件首次 `build()` 前需要准备的数据可以在 `aboutToAppear()` 初始化。回调跟随组件实例，新建实例会再次执行。只解析资源引用，避免对已经转好的字符串重复解析。

文档

- [华为 MVVM 模式（V1）待办示例](https://developer.huawei.com/consumer/cn/doc/doccenter-capabilities/arkts-mvvm/)

## 生命周期：自定义组件 / 页面 / UIAbility

### 生命周期怎么区分

| 层次 | 回调 | 适用场景 |
|---|---|---|
| 自定义组件 | `aboutToAppear()` / `onDidBuild()` / `aboutToDisappear()` | 首次 `build()` 前初始化，首次构建完成后记日志，销毁前释放订阅或定时器 |
| `@Entry` 页面 | `onPageShow()` / `onPageHide()` / `onBackPress()` | 记录页面显示、隐藏和返回操作，或恢复、暂停页面任务 |
| `UIAbility` 实例 | `onCreate()` / `onDestroy()` | 初始化、释放随 Ability 实例存续的资源 |
| `WindowStage` | `onWindowStageCreate()` / `onWindowStageDestroy()` | 加载页面内容、管理窗口相关资源 |
| `UIAbility` 前后台 | `onForeground()` / `onBackground()` | 回到前台时恢复任务，进入后台时暂停任务 |

文档

- [自定义组件生命周期](https://developer.huawei.com/consumer/cn/doc/harmonyOS-guides/arkts-page-custom-components-lifecycle/)
- [Router 页面生命周期](https://developer.huawei.com/consumer/cn/doc/HarmonyOS-Guides/arkts-routing/)
- [UIAbility 生命周期](https://developer.huawei.com/consumer/cn/doc/doccenter-capabilities/uiability-lifecycle)

### HiLog 日志调试

- 最佳场景是观察页面切换、组件移除、应用前后台切换分别触发了哪些回调。日志加上页面或组件名，便于分辨事件来源。
- 从 V1 页打开 V2 页，再返回 V1 页，`hilog` 记录了 V1 隐藏、V2 显示和 V1 再次显示。返回后 V1 的计算结果仍在，说明这次切页保留了 V1 页的状态。
- 测组件销毁时可以用 `if/else` 实际移除组件实例，并单独看 `aboutToDisappear()` 的日志。现有记录观察到 `CalculatorBoard` 挂载，返回键场景未观察到卸载，组件销毁仍待单独验证。
- 切到桌面再回应用，观察的是 `UIAbility` 前后台。退出并重建实例时再检查创建和销毁回调。

文档

- [HiLog](https://developer.huawei.com/consumer/cn/doc/harmonyOS-guides/hilog/)
- [Week3Practice 测试记录](Week3Practice/TESTCASE.md)

### 常见坑

- 更新了一次状态就等 `onDidBuild()` 日志。该回调对应组件首次构建。
- 页面隐藏后就判断组件已销毁。用 `aboutToDisappear()` 的日志单独确认组件是否被移除。
- 在 `aboutToDisappear()` 中更新状态变量。组件销毁前集中释放订阅和定时器。

## MVVM 与交互建模

### MVVM 双版本对照：计算器

- **Model**：`Calculator` 保存输入串、当前值、待执行运算符和阶段，按事件执行输入、退格、选运算符、求值等规则。`Rational` 保存约分后的整数比，转换为显示文本时才舍入。
- **ViewModel**：`CalculatorVM.dispatch(event)` 接收强类型 `CalculatorEvent`，调用模型并提供 `display` 和 `expression`。状态变化时返回新快照。按键 `label` 用于显示，`event` 决定行为。
- **View**：`Index` 用 `@State` 持有快照，经 `CalculatorBoard` 的 `@Link` 接回新快照。`IndexV2` 用 `@Local` 持有自己的快照，在键盘回调里更新。两页复用 `DisplayPanel`、`Keypad` 和键位配置。`DisplayPanel` 是 V1 组件，V2 页面复用它时只传 `expression`、`display` 两个字符串。
- 双版本接口对照的重点是**谁持有快照、事件在哪里回写**。这里两页共用 `dispatch(event)`，各自初始化快照。V1 算出 `20` 后打开 V2，V2 从 `0` 开始，返回 V1 仍显示 `20`。

文档

- [项目 MVVM 架构约定](architecture.md)
- [Week3Practice](Week3Practice/README.md)
- [按键流程与 V2 对照](Week3Practice/REQUIREMENTS.md)

### 用 ECE2700 的 FSM / HLSM 看交互

- 收藏按钮可以用两态 FSM 理解。当前是未收藏或已收藏，点击触发状态翻转，按钮外观由当前状态决定。
- 计算器用 HLSM 拆开看。`CalculatorPhase` 表示控制阶段，输入串、累积值、待执行运算符相当于数据寄存器，`Rational` 四则运算对应数据通路。按键事件触发阶段转移与数据更新，ViewModel 将结果转成显示文本。

| 当前阶段 | 事件 | 下一步 |
|---|---|---|
| 输入数字 `EnteringNumber` | 选运算符 | 记住运算符，已有完整的待执行运算时先计算，然后等待右操作数 |
| 等待右操作数 `WaitingForOperand` | 输入数字 | 保留左值和运算符，开始编辑右操作数 |
| 等待右操作数 `WaitingForOperand` | 连按运算符或按等号 | 新运算符替换旧符，等号保持原状 |
| 显示结果 `ShowingResult` | 输入数字或选运算符 | 数字开始新一轮输入，运算符使用当前结果继续计算 |
| 错误 `Error` | 输入数字或 AC | 开始新输入或重置为 `0` |

- 用一串事件验证转移和数据。`2 + 3 × 4 =` 按键顺序即时连算得到 `20`。`1 ÷ 3 × 3 =` 得到 `1`，计算过程使用精确分数，屏幕上的有限位数只用于展示。
- 测试时分开观察计算规则和 UI 状态。模型测试检查结果和阶段转移，模拟器检查按键、页面之间的状态归属和实际触发的日志。
