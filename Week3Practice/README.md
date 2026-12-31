# Week3Practice 计算器

HarmonyOS API 26 手机计算器，采用 ArkTS、Stage 模型和 ArkUI V1 状态管理。按键入顺序即时连算，分数精确求值，显示时才舍入。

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
