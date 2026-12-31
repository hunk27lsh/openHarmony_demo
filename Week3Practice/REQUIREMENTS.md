# 第三周 · 手机计算器

用计算器替代课程中的计数器，练习 ArkUI V1 父子状态同步和页面、组件生命周期。目标设备为 HarmonyOS API 26 手机。

## 操作

屏幕上方显示最近一步算式和当前输入或结果。下方按四列排列，0 占两列。

```text
AC   ±   ⌫   ÷
 7   8   9   ×
 4   5   6   −
 1   2   3   +
   0     .   =
```

按键顺序即时计算，`2 + 3 × 4 =` 得 20。连续按运算符替换待执行符，缺右操作数时等号保持原状。出结果后，数字开始新计算，运算符接着算。除零显示“不能除以 0”，按数字重新输入或用 AC 清空。

输入时保留小数点和末尾零。十进制字符串直接转为约分后的整数比，只有显示时才四舍五入到最多 12 位小数，去掉多余尾零。因此 `1 ÷ 3 × 3 =` 得 1。

## 按键流程设计

V1 MVVM，不改 UI 布局。数据流：强类型事件 → `Calculator` 语义方法 → VM 格式化 → 新快照 → 页面 `@State` → 显示组件 `@Prop`。

- **模型**：`model/Calculator.ets` 导出阶段枚举 `CalculatorPhase`（`EnteringNumber`、`WaitingForOperand`、`ShowingResult`、`Error`），无待执行符用 `null`。`model/BinaryOperator.ets` 定义数值枚举 `Add`、`Subtract`、`Multiply`、`Divide`。`Calculator` 不可变，暴露语义方法 `inputDigit`、`inputDecimal`、`selectOperator`、`toggleSign`、`backspace`、`evaluate`；AC 用 `initial`。内部保留精确有理数和原始输入串，不处理按键字符或中文提示文案。
- **事件契约**：`viewmodel/CalculatorEvent.ets` 导出 `Action` 枚举（`InputDecimal`、`ToggleSign`、`Backspace`、`Clear`、`Evaluate`）、携带 `digit: number` 的 `InputDigit(digit: number)`、携带 `operator: BinaryOperator` 的 `SelectOperator(operator: BinaryOperator)`，均为只读类，联合为 `CalculatorEvent`。
- **VM**：`CalculatorVM.dispatch(event)` 解释事件、格式化最近算式与错误、返回新快照。
- **视图**：`views/Keypad` 为外部键位配置，`id` 仅用于渲染、`label` 仅用于显示、`event` 强类型；`CalculatorBoard` 经 `@Link` 整体写回。保留页面 `@State`、显示组件 `@Prop` 与生命周期。

步骤：事件契约 → 模型 → VM 与测试 → 视图 → 整体回归；逐层迁移，每一步保持工程可编译。

## V2 对照页面（IndexV2）

新增独立页面 `pages/IndexV2.ets`（`@Entry @ComponentV2`），验证 V2 状态管理与既有组件复用：

- **状态**：页面持有 `@Local snapshot: CalculatorVM`，事件回调中整体替换为 `dispatch(event)` 返回的新快照；V1 页面仍用 `@State snapshot` + `CalculatorBoard @Link`，两者互不影响。
- **复用**：直接复用现有 `DisplayPanel`（传入 `expression`、`display` 两个标量）与 `Keypad`（`keys: BASIC_KEYS`、`onEvent` 回调），不复制业务逻辑、组件或 VM；不跨版本传递响应式对象。V2 键盘外层包 `Column.layoutWeight(1)`。
- **导航**：V1 页面增加小按钮跳转到 V2（`pushUrl`），V2 页面按钮返回（`back`），两页在 `main_pages.json` 注册。配色沿用 `CalculatorTheme`，键盘布局保持完整四列五行。

## 扩展

M+、M− 可在会话中增加独立寄存器，直接使用精确值，AC 只清当前计算。科学模式可替换即时求值器，单独处理优先级、函数和近似值，沿用显示组件和键盘事件接口。本次只实现有理数四则运算。
