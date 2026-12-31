# ArkUI 项目的 MVVM 架构约定

本文作为 `projects/` 下 ArkTS Stage 应用与教学 demo 的架构参考。V1、V2 指 ArkUI 状态管理版本，两者共用 Model、View、ViewModel 的职责划分。每个项目在 `REQUIREMENTS.md` 记录自己的版本选择、页面结构和模块依赖。

## 选择 V1 或 V2

按项目需求选择，不预设默认版本。项目可以整体使用一套版本，也可以按页面或功能分别选择；同一个自定义组件内只使用一套状态管理装饰器。

| 关注点 | V1 | V2 |
| --- | --- | --- |
| 组件与本地状态 | `@Component`；页面以 `@State` 持有 ViewModel 或本地值 | `@ComponentV2`；组件拥有且需要观察替换的值用 `@Local` |
| 父传子展示 | 标量展示参数用 `@Prop`，父更新可覆盖子组件的局部修改 | 用 `@Param` 接收输入，子组件通过 `@Event` 请求所有者修改 |
| 子组件请求写入 | 默认传回调；确需共同编辑父状态时，子声明 `@Link`，父用 `$变量名` 传入绑定 | 采用参数和事件对；需要双向绑定语法时，以 `@Param value` 配对 `@Event $value` |
| 对象与嵌套字段 | 用 `@Observed` 修饰需观察的类；子组件用 `@ObjectLink` 接收对应对象。需要字段级精确跟踪时使用 `@Track` | 用 `@ObservedV2` 修饰类，给实际驱动 UI 的属性加 `@Trace`；需要观察的嵌套对象也按此建模 |
| 派生值 | 用基于已观察字段的计算，并在渲染时读取 | 可用 `@Computed` getter 表达依赖可观察字段的派生值 |
| 跨层共享 | 有明确祖先所有者时可用 `@Provide` / `@Consume` | 对应使用 `@Provider` / `@Consumer` |

选择时看这些条件：

- **V1**：已有工程或组件基于 V1；页面状态以组件内 `@State` 和父子 `@Prop` / `@Link` 为主；依赖的组件或第三方库只支持 V1。
- **V2**：需要深度观测、属性级精准更新、`@Computed` 或 `@Monitor`；希望状态模型独立于 UI；新页面使用 `AppStorageV2` / `PersistenceV2` 做全局或持久化状态。
- 纯展示页面保留组件内状态即可，不必为了套用分层额外引入状态设施。

## 目录和依赖

以 `entry/src/main/ets/` 为例，项目按职责建立下列目录。

| 位置 | 负责什么 | 可以依赖什么 |
| --- | --- | --- |
| `pages/` | 路由入口、页面布局、创建或接收页面 ViewModel、连接子组件事件、启动和清理页面任务 | 视图组件、ViewModel |
| `views/` | 显示传入值，管理焦点、展开等本地交互，向上报告用户动作 | 展示所需类型、其他视图组件 |
| `viewmodel/` | 定义页面可读状态和意图方法，如 `toggle(id)`、`retry()`；调用 Model 并把结果转换成展示状态 | Model、所需数据访问接口 |
| `model/` | 实体、计算与校验规则。例如用稳定 ID 标识列表项，并根据业务规则判断操作是否合法 | 领域类型及所需基础能力 |
| `data/`（按需） | 读取资源、网络或数据库，将原始记录转换为模型。出现多数据源或缓存协调时再抽取 Repository | 模型类型、具体数据源 SDK |

`pages/` 与 `views/` 都属于 View。已有工程可继续用 `components/`、`models/` 等同义目录。页面增加后，可按功能组织相关文件，仍保持上述依赖方向。Model 不依赖状态管理版本，可以脱离页面使用；ViewModel 的方法接收业务参数，导航、弹窗和组件控制器由 View 处理。

## 状态归属和事件流

以列表勾选为例：页面持有列表 ViewModel，行组件接收条目的标题、选中值和点击回调。点击后，行报告条目 ID，页面调用 `vm.toggle(id)`，ViewModel 应用规则并更新条目。行的勾选标记和页头的选中数都读取这份状态。列表项使用稳定 ID 作为渲染键，排序后仍对同一条目执行操作。

- **局部状态**由使用它的组件持有。多个兄弟组件需要同步时，把所有权提升到最近的共同父组件或其 ViewModel。跨页面共享时，在项目需求里写明共享范围、创建时机和释放时机。
- **派生状态**从原始状态计算，如根据条目得到选中数。可编辑草稿可以保存独立副本，提交时写回原始状态。
- **副作用**由事件或生命周期触发。`build()` 只描述界面。异步读取由 ViewModel 管理加载、结果和失败状态；订阅和定时器由创建者在对应生命周期释放。
- **可复用组件**接收所需值和语义明确的事件，例如 `onToggle(id)`。只有与特定功能紧密绑定且确实需要操作同一对象的组件，才传入可观察对象。

## V1 的列表勾选

页面以 `@State vm` 持有列表 ViewModel。一种适合小型 demo 的实现是让 `toggle(id)` 生成更新后的条目和新数组，再赋给 ViewModel 的可观察列表属性。页面从该属性渲染每行并计算选中数，行通过 `@Prop` 接收标量、通过回调报告 ID。

若选择原地修改行对象，将行对象建模为 `@Observed` 类（需要字段级跟踪时给字段加 `@Track`），让直接读取它的行组件通过 `@ObjectLink` 观察；整个引用的替换交给所有者。

## V2 的列表勾选

页面以 `@ComponentV2` 组装界面。列表 ViewModel 和可编辑行对象使用 `@ObservedV2`，列表引用及行的 `selected` 等展示字段按需标记 `@Trace`。页面通过 `@Param` 下发选中值，行通过 `@Event` 报告 ID。`toggle(id)` 修改对应行的 `selected`，读取它的界面会更新；ViewModel 的 `@Computed` getter 遍历条目并读取 `selected`，页头读取该 getter 得到最新计数。

ViewModel 实例可替换时，页面用 `@Local` 观察引用；实例固定时，字段更新由 `@Trace` 跟踪。

## V1 与 V2 的兼容设计

目标是项目以某个版本为主开发时，能够在清晰边界接入另一版本的页面或组件。Model、纯业务逻辑、样式和资源可以共享；状态装饰器和组件声明按版本分别实现。

### 分层与复用

- **Model / Data 保持版本中立**：只写普通 ArkTS 类、类型、规则和数据访问逻辑，不使用 `@Observed`、`@ObservedV2`、`@Trace`、`@State` 等状态装饰器。这样 V1 和 V2 的 ViewModel 可以复用同一套 Model 与 Data。
- **ViewModel 按版本封装**：业务规则和计算放在普通类或方法中；V1、V2 的 ViewModel 只保留各自的状态装饰和调用。需要同一页面同时服务两版时，可以选择页面主导版本，或维护两个方法契约一致的 ViewModel。
- **Page / View 按版本编写**：`@Component` 与 `@ComponentV2` 组件分别实现；跨版本复用的界面以展示内容和普通参数为主，需要时保留 V1/V2 两份薄封装，不共享带状态装饰器的基类或 ViewModel。
- 同一个类不同时使用 `@Observed` 和 `@ObservedV2`；同一个自定义组件内不混用 V1 与 V2 的装饰器。

### 组件嵌套与传值

`@Component` 和 `@ComponentV2` 可以互相作为子组件嵌套，边界传值按用途处理：

| 场景 | 写法 |
| --- | --- |
| 只展示或传简单值 | 传普通值或简单类型；V2 子组件用 `@Param` 接收，事件通过回调或 `@Event` 上报 |
| V1 状态变量传给 V2 子组件并联动 | V1 父组件在 V2 子组件构造处调用 `UIUtils.enableV2Compatibility(状态变量)`，V2 子组件用 `@Param` 接收 |
| V2 状态变量传给 V1 子组件并联动 | V2 父组件的 `@Local` 使用 `UIUtils.enableV2Compatibility(UIUtils.makeV1Observed(对象))`；若对象是 `@Observed` 类，可直接 `enableV2Compatibility(对象)`；V1 子组件用 `@ObjectLink` 接收 |

API 19 及以上（当前工作区为 API 26）可以直接使用上述接口：

```ts
// V1 页面传复杂对象给 V2 子组件
import { UIUtils } from '@kit.ArkUI';

@Observed
class Item {
  @Track name: string = '';
}

@Component
struct ParentV1 {
  @State item: Item = new Item();

  build() {
    Column() {
      ChildV2({ item: UIUtils.enableV2Compatibility(this.item) })
    }
  }
}

@ComponentV2
struct ChildV2 {
  @Param item: Item = new Item();

  build() {
    Text(this.item.name)
  }
}
```

```ts
// V2 页面传复杂对象给 V1 子组件
import { UIUtils } from '@kit.ArkUI';

class Item {
  name: string = '';
}

@ComponentV2
struct ParentV2 {
  @Local item: Item =
    UIUtils.enableV2Compatibility(UIUtils.makeV1Observed(new Item()));

  build() {
    Column() {
      ChildV1({ item: this.item })
    }
  }
}

@Component
struct ChildV1 {
  @ObjectLink item: Item;

  build() {
    Text(this.item.name)
  }
}
```

使用桥接接口时注意：

- `enableV2Compatibility` 只作用于 V1 的状态变量；`enableV2Compatibility` 和 `makeV1Observed` 接收对象，不支持非对象类型、`undefined` 或 `null`。
- 不支持把 `@ObservedV2` 对象、`makeObserved` 的返回值或 V2 装饰器装饰的 `Array`、`Map`、`Set`、`Date` 传给这两个接口。
- `makeV1Observed` 只包装第一层，不会递归；向桥接后的容器新增元素时，新元素同样需要是 `@Observed` 类的实例或经过 `makeV1Observed` 包装。
- 优先用简单值和事件回调传递；只有需要跨版本共享可观察对象时才使用桥接接口。

## 官方资料

- [华为开发者文档 · ArkTS 状态管理入口](https://developer.huawei.com/consumer/cn/doc/doccenter-capabilities/arkts-state-management)
- [华为开发者文档 · MVVM 模式（V1）](https://developer.huawei.com/consumer/cn/doc/HarmonyOS-Guides/arkts-mvvm/)
- [华为开发者文档 · MVVM 模式（V2）](https://developer.huawei.com/consumer/cn/doc/harmonyos-Guides/arkts-mvvm-v2/)
- [华为开发者文档 · 状态管理 V1 和 V2 混用指导（API 19 及之后）](https://developer.huawei.com/consumer/cn/doc/harmonyos-guides/arkts-v1-v2-mixusage)
- [华为开发者文档 · V1-V2 迁移概述](https://developer.huawei.com/consumer/cn/doc/harmonyos-guides/arkts-v1-v2-migration)
