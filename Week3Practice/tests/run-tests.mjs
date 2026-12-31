/**
 * Node 测试：验证 Rational 与 Calculator 的核心行为。
 * 运行方式：node tests/run-tests.mjs
 */
import { registerHooks, stripTypeScriptTypes } from 'node:module';
import { readFileSync } from 'node:fs';

const modelRoot = new URL('../entry/src/main/ets/model/', import.meta.url);
registerHooks({
  resolve(name, context, next) {
    if (name === './Rational' && context.parentURL?.startsWith(modelRoot.href)) {
      return { shortCircuit: true, url: new URL('Rational.ets', modelRoot).href };
    }
    return next(name, context);
  },
  load(url, context, next) {
    if (!url.startsWith(modelRoot.href)) return next(url, context);
    const source = stripTypeScriptTypes(readFileSync(new URL(url), 'utf8'));
    return { shortCircuit: true, format: 'module', source };
  }
});
const { Rational } = await import(new URL('Rational.ets', modelRoot));
const { Calculator } = await import(new URL('Calculator.ets', modelRoot));

let passed = 0;
let failed = 0;

function assert(condition, message) {
  if (condition) {
    passed++;
    console.log(`✓ ${message}`);
  } else {
    failed++;
    console.log(`✗ ${message}`);
  }
}

function assertEq(actual, expected, message) {
  if (actual === expected) {
    passed++;
    console.log(`✓ ${message}`);
  } else {
    failed++;
    console.log(`✗ ${message}: 期望 ${expected}, 实际 ${actual}`);
  }
}

function runSequence(initial, keys) {
  return [...keys].reduce((state, key) => state.press(key), initial);
}

function scenario(title) {
  console.log(`\n=== ${title} ===`);
}

scenario('Rational：构造、约分与符号规范化');

const fourEighths = Rational.of(BigInt(4), BigInt(8));
assertEq(fourEighths.n.toString(), '1', 'Rational 约分 4/8 分子');
assertEq(fourEighths.d.toString(), '2', 'Rational 约分 4/8 分母');

const sixOverMinusFour = Rational.of(BigInt(6), BigInt(-4));
assertEq(sixOverMinusFour.n.toString(), '-3', 'Rational 负分母规范化分子');
assertEq(sixOverMinusFour.d.toString(), '2', 'Rational 负分母规范化分母');

scenario('Rational：解析与精度舍入');

assertEq(Rational.parse('42').display(), '42', 'Rational.parse 整数');
assertEq(Rational.parse('3.14').display(), '3.14', 'Rational.parse 小数');
assertEq(Rational.parse('0.123456789012').display(), '0.123456789012', 'Rational.parse 12 位小数');

const thirteenDigitRoundedUp = Rational.parse('0.1234567890129');
assertEq(thirteenDigitRoundedUp.display(), '0.123456789013', 'Rational.parse 第 13 位四舍五入进位');
assertEq(Rational.parse('0.1234567890124').display(), '0.123456789012', 'Rational.parse 第 13 位四舍五入舍去');
assertEq(Rational.parse('0.9999999999999').display(), '1', 'Rational 舍入进位到整数');
assertEq(Rational.parse('-0.0000000000001').display(), '0', 'Rational 不显示负零');

assertEq(Rational.parse('1.500').display(), '1.5', 'Rational.parse 去尾零');
assertEq(Rational.parse('-2.5').display(), '-2.5', 'Rational.parse 负数');

const thirteenDigitExact = Rational.parse('0.1234567890129');
assertEq(thirteenDigitExact.n, BigInt('1234567890129'), 'Rational 解析保留全部有效位');
assertEq(Rational.parse('1.500').n.toString(), '3', '去尾零不影响内部精度表示');

scenario('Rational：四则运算与除零');

const third = Rational.of(BigInt(1), BigInt(3));
const sixth = Rational.of(BigInt(1), BigInt(6));

const sum = third.add(sixth);
assertEq(sum.display(), '0.5', 'Rational 加法 1/3 + 1/6');
assertEq(sum.n.toString(), '1', 'Rational 加法结果约分分子');
assertEq(sum.d.toString(), '2', 'Rational 加法结果约分分母');

const difference = third.sub(sixth);
assertEq(difference.display(), '0.166666666667', 'Rational 减法 1/3 - 1/6 按 12 位舍入');
assertEq(difference.n.toString(), '1', 'Rational 减法结果约分 1/3 - 1/6 = 1/6');
assertEq(third.display(), '0.333333333333', 'Rational 1/3 舍去末位');

const product = Rational.of(BigInt(2), BigInt(3)).mul(Rational.of(BigInt(3), BigInt(4)));
assertEq(product.display(), '0.5', 'Rational 乘法 2/3 × 3/4');

const quotient = Rational.of(BigInt(1), BigInt(2)).div(Rational.of(BigInt(3), BigInt(4)));
assertEq(quotient.display(), '0.666666666667', 'Rational 除法 1/2 ÷ 3/4');

try {
  Rational.of(BigInt(1), BigInt(1)).div(Rational.of(BigInt(0), BigInt(1)));
  assert(false, 'Rational 除零应抛异常');
} catch (error) {
  assert(true, 'Rational 除零抛异常');
}

const decimalSum = Rational.parse('0.1').add(Rational.parse('0.2'));
assertEq(decimalSum.display(), '0.3', 'Rational 精确加法 0.1 + 0.2');

scenario('Calculator：初始状态与数字输入');

assertEq(Calculator.initial().display, '0', 'Calculator 初始 display');
assertEq(Calculator.initial().expression, '', 'Calculator 初始 expression');
assertEq(runSequence(Calculator.initial(), ['1', '2']).display, '12', 'Calculator 数字输入 12');
assertEq(runSequence(Calculator.initial(), ['3', '.', '1', '4']).display, '3.14', 'Calculator 小数点输入 3.14');
assertEq(runSequence(Calculator.initial(), ['3', '.', '1', '4', '.']).display, '3.14', 'Calculator 重复小数点忽略');
assertEq(runSequence(Calculator.initial(), ['0', '0', '0', '7']).display, '7', 'Calculator 前导零归一');

scenario('Calculator：四则、连算与运算符替换');

assertEq(runSequence(Calculator.initial(), ['2', '+', '3', '=']).display, '5', 'Calculator 2 + 3 = 5');
assertEq(runSequence(Calculator.initial(), ['1', '0', '−', '3', '=']).display, '7', 'Calculator 10 − 3 = 7');
assertEq(runSequence(Calculator.initial(), ['1', '0', '÷', '4', '=']).display, '2.5', 'Calculator 10 ÷ 4 = 2.5');
assertEq(runSequence(Calculator.initial(), ['0', '.', '1', '+', '0', '.', '2', '=']).display, '0.3', 'Calculator 精确 0.1 + 0.2 = 0.3');
assertEq(runSequence(Calculator.initial(), ['1', '+', '2', '+', '3', '+', '4', '=']).display, '10', 'Calculator 连加 1 + 2 + 3 + 4 = 10');
assertEq(runSequence(Calculator.initial(), ['2', '+', '3', '×', '4', '=']).display, '20', 'Calculator 连算 2 + 3 × 4 = 20 按顺序计算');

const operatorReplaced = runSequence(Calculator.initial(), ['5', '+', '×']);
assertEq(operatorReplaced.display, '5', 'Calculator 连续运算符替换后显示不变');
assertEq(operatorReplaced.press('3').press('=').display, '15', 'Calculator 连续运算符替换 5 × 3 = 15');

scenario('Calculator：等号缺右值、结果重开与精确续算');

assertEq(runSequence(Calculator.initial(), ['2', '+', '=']).display, '2', 'Calculator 缺右值按等号显示不变');
assertEq(runSequence(Calculator.initial(), ['2', '+', '3', '=', '7']).display, '7', 'Calculator 结果后输入数字重新开算');
assertEq(runSequence(Calculator.initial(), ['2', '+', '3', '=', '×', '4', '=']).display, '20', 'Calculator 结果后按运算符精确续算 5 × 4 = 20');
assertEq(runSequence(Calculator.initial(), ['5', '+', '2', '=', '7', '+', '1', '=']).display, '8', 'Calculator 结果续算后再等号');

scenario('Calculator：除零错误与恢复');

const divideByZero = runSequence(Calculator.initial(), ['5', '÷', '0', '=']);
assertEq(divideByZero.display, '不能除以 0', 'Calculator 除零提示');
assertEq(divideByZero.press('7').display, '7', 'Calculator 除零后输入数字恢复');
assertEq(runSequence(divideByZero, ['AC']).display, '0', 'Calculator 除零后 AC 恢复');
assertEq(runSequence(Calculator.initial(), ['4', '÷', '0', '+']).display, '不能除以 0', 'Calculator 除零后继续运算仍提示');

scenario('Calculator：退格与符号切换');

assertEq(runSequence(Calculator.initial(), ['1', '2', '3', '⌫']).display, '12', 'Calculator 退格删除末位');
assertEq(runSequence(Calculator.initial(), ['5', '⌫']).display, '0', 'Calculator 退格到空显示 0');

const negated = runSequence(Calculator.initial(), ['5', '±']);
assertEq(negated.display, '-5', 'Calculator 正数按 ± 变负');
assertEq(negated.press('±').display, '5', 'Calculator 负数按 ± 变正');
assertEq(runSequence(Calculator.initial(), ['±', '5', '+', '3', '=']).display, '-2', 'Calculator -5 + 3 = -2');
assertEq(runSequence(Calculator.initial(), ['5', '×', '±', '2', '=']).display, '-10', 'Calculator 5 × ±2 = -10');
assertEq(runSequence(Calculator.initial(), ['1', '÷', '3', '=', '±', '×', '3', '=']).display, '-1', 'Calculator 结果取负后续算');

scenario('Calculator：大数精度与表达式构建');

assertEq(runSequence(Calculator.initial(), ['9', '0', '0', '7', '1', '9', '9', '2', '5', '4', '7', '4', '0', '9', '9', '3', '+', '1', '=']).display,
  '9007199254740994', 'Calculator 超出双精度安全整数仍精确加 1');

const expressionCalc = runSequence(Calculator.initial(), ['2', '+', '3']);
assert(expressionCalc.expression.includes('2') && expressionCalc.expression.includes('+') && expressionCalc.expression.includes('3'),
  'Calculator expression 包含操作数与运算符');

scenario('Calculator：补充组合用例');

const chainedCases = [
  { keys: ['1', '÷', '3', '=', '×', '3', '='], expected: '1', title: '先等号再运算符续算' },
  { keys: ['1', '÷', '3', '×', '3', '='], expected: '1', title: '连续运算符连算' }
];
for (const { keys, expected, title } of chainedCases) {
  assertEq(runSequence(Calculator.initial(), keys).display, expected, `Calculator ${title}`);
}

console.log('\n=== 测试总结 ===');
console.log(`通过: ${passed}, 失败: ${failed}`);
if (failed > 0) {
  process.exit(1);
}
