# Week3Practice 计算器

HarmonyOS API 26 手机计算器，采用 ArkTS、Stage 模型。首页使用 ArkUI V1 状态管理，可通过「打开 V2」切换到 V2 状态管理页，再返回 V1 页。两页各自持有独立的 `CalculatorVM` 快照（状态互不共享），但复用同一个 `dispatch` API 处理按键事件。按键入顺序即时连算，分数精确求值，显示时才舍入。

[需求与设计](REQUIREMENTS.md) · [测试记录](TESTCASE.md) · [变更记录](CHANGELOG.md)

## 构建

从 `projects` 目录执行：

```bash
bash ../scripts/build.sh --project Week3Practice --mode debug
```

## 安装与运行

```bash
bash ../scripts/install-hap.sh --project Week3Practice
bash ../scripts/run-app.sh --project Week3Practice
```

## 模型测试（Node.js 26）

```bash
node Week3Practice/tests/run-tests.mjs
```
