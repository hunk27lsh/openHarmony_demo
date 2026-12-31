# 测试记录

## 2026-12-31 设备验证（Phone26）

环境：Phone26 模拟器，1280×2832，Debug 未签名 HAP。

### 构建与安装

- Debug 未签名 HAP 安装、启动成功。
- Lint：0 错误 2 警告（DisplayPanel/Keypad 建议 @Builder，保留复用组件）。
- Node26 直接载入 ets 模型：57 通过，0 失败。

### 模拟器交互（点击并读取布局树）

- 2+3×4=20。
- 1÷3=0.333333333333，再×3=1。
- 0.1+0.2=0.3。
- 8÷0=显示「不能除以 0」。
- 接 72⌫±−3= 得到 -10。
- 0 键为双倍宽度。
- hilog 观察到 CalculatorBoard mounted、Index page shown/hidden。
- 返回键未观察到 unmounted，不算通过。
