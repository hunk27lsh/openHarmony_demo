# 更新日志

## 2026-12-31

- 新增 Week3Practice 计算器示例（API26 ArkTS Stage V1）：
  - 计算面板与数字键盘组件，按键入顺序即时连算；
  - 除零提示、退格、正负号切换与连续运算符替换；
  - 用分数保存精确值，显示时最多保留 12 位小数；
  - 数字键 0 采用双倍宽度布局；
  - 组件挂载与页面显示/隐藏输出 hilog 日志；
  - Node26 直接加载 ets 模型单元测试。
- 整理代码风格：提取主题配色和日志常量，补充 `Rational` 零值与取反方法，测试改为表驱动。
- 新增 `BinaryOperator` 数值枚举与 `CalculatorEvent` 强类型按键契约（`Action`、`InputDigit`、`SelectOperator`）。
- 引入不可变 `CalculatorPhase` 阶段与语义计算方法；计算展示逻辑移出 Model。
- CalculatorVM.dispatch 按类型分派事件，统一生成显示快照和最近算式。
- 基础键位配置外置；键盘派发强类型事件，移除字符串按键接口。
- 新增双页复用：「打开 V2」进入 V2 状态管理页并返回 V1 页；两页各自持有独立 `CalculatorVM` 快照（状态互不共享），共用同一个 `dispatch` API。
