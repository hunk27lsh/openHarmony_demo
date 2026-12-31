/**
 * Node 测试：验证 Rational 与 Calculator 的核心行为。
 * 运行方式：node tests/run-tests.mjs
 */
import { registerHooks, stripTypeScriptTypes } from 'node:module';
import { readFileSync } from 'node:fs';

const root = new URL('../entry/src/main/ets/model/', import.meta.url);
registerHooks({
  resolve(name, context, next) {
    if (name === './Rational' && context.parentURL?.startsWith(root.href)) {
      return { shortCircuit: true, url: new URL('Rational.ets', root).href };
    }
    return next(name, context);
  },
  load(url, context, next) {
    if (!url.startsWith(root.href)) return next(url, context);
    const source = stripTypeScriptTypes(readFileSync(new URL(url), 'utf8'));
    return { shortCircuit: true, format: 'module', source };
  }
});
const { Rational } = await import(new URL('Rational.ets', root));
const { Calculator } = await import(new URL('Calculator.ets', root));

let passed = 0;
let failed = 0;

function assert(cond, msg) {
  if (cond) {
    passed++;
    console.log(`✓ ${msg}`);
  } else {
    failed++;
    console.log(`✗ ${msg}`);
  }
}

function assertEq(actual, expected, msg) {
  if (actual === expected) {
    passed++;
    console.log(`✓ ${msg}`);
  } else {
    failed++;
    console.log(`✗ ${msg}: expected ${expected}, got ${actual}`);
  }
}

// ============ Rational 测试 ============

console.log('\n=== Rational 测试 ===');

// 构造与约分
const r1 = Rational.of(BigInt(4), BigInt(8));
assertEq(r1.n.toString(), '1', 'Rational 约分 4/8 -> 1');
assertEq(r1.d.toString(), '2', 'Rational 约分 4/8 -> 2');

const r2 = Rational.of(BigInt(6), BigInt(-4));
assertEq(r2.n.toString(), '-3', 'Rational 负分母规范化');
assertEq(r2.d.toString(), '2', 'Rational 负分母规范化分母');

// 解析整数
const r3 = Rational.parse('42');
assertEq(r3.display(), '42', 'Rational.parse 整数');

// 解析小数
const r4 = Rational.parse('3.14');
assertEq(r4.display(), '3.14', 'Rational.parse 小数');

// 解析最多 12 位小数
const r5 = Rational.parse('0.123456789012');
assertEq(r5.display(), '0.123456789012', 'Rational.parse 12位小数');

// 超出 12 位时只舍入显示
const r6 = Rational.parse('0.1234567890129');
assertEq(r6.display(), '0.123456789013', 'Rational.parse 13位四舍五入进位');

const r7 = Rational.parse('0.1234567890124');
assertEq(r7.display(), '0.123456789012', 'Rational.parse 13位四舍五入舍去');

// 去尾零
const r8 = Rational.parse('1.500');
assertEq(r8.display(), '1.5', 'Rational.parse 去尾零');

// 负数解析
const r9 = Rational.parse('-2.5');
assertEq(r9.display(), '-2.5', 'Rational.parse 负数');

// 加法（用分数构造验证精确性）
const r10 = Rational.of(BigInt(1), BigInt(3));
const r11 = Rational.of(BigInt(1), BigInt(6));
const sum = r10.add(r11);
assertEq(sum.display(), '0.5', 'Rational 加法 1/3 + 1/6');
assertEq(sum.n.toString(), '1', 'Rational 加法结果约分 1/3+1/6=1/2');
assertEq(sum.d.toString(), '2', 'Rational 加法结果分母');

// 减法
const diff = r10.sub(r11);
assertEq(diff.display(), '0.166666666667', 'Rational 减法 1/3 - 1/6 (12位舍入)');
assertEq(diff.n.toString(), '1', 'Rational 减法结果约分 1/3-1/6=1/6');

// 乘法
const prod = Rational.of(BigInt(2), BigInt(3)).mul(Rational.of(BigInt(3), BigInt(4)));
assertEq(prod.display(), '0.5', 'Rational 乘法 2/3 × 3/4');

// 除法
const quot = Rational.of(BigInt(1), BigInt(2)).div(Rational.of(BigInt(3), BigInt(4)));
assertEq(quot.display(), '0.666666666667', 'Rational 除法 1/2 ÷ 3/4');

// 除零抛异常
try {
  Rational.of(BigInt(1), BigInt(1)).div(Rational.of(BigInt(0), BigInt(1)));
  assert(false, 'Rational 除零应抛异常');
} catch (e) {
  assert(true, 'Rational 除零抛异常');
}

assertEq(r6.n, 1234567890129n, '输入保留全部有效位');
assertEq(Rational.parse('0.9999999999999').display(), '1', '舍入进位');
assertEq(Rational.parse('-0.0000000000001').display(), '0', '不显示负零');
assertEq(r10.display(), '0.333333333333', '1/3 舍去末位');

// 精确计算验证：0.1 + 0.2 = 0.3
const r12 = Rational.parse('0.1');
const r13 = Rational.parse('0.2');
const exact = r12.add(r13);
assertEq(exact.display(), '0.3', 'Rational 精确加法 0.1 + 0.2');

// ============ Calculator 测试 ============

console.log('\n=== Calculator 测试 ===');

// 初始状态
let calc = Calculator.initial();
assertEq(calc.display, '0', 'Calculator 初始 display');
assertEq(calc.expression, '', 'Calculator 初始 expression');

// 数字输入
calc = calc.press('1').press('2');
assertEq(calc.display, '12', 'Calculator 数字输入 12');

// 加法
calc = Calculator.initial().press('2').press('+').press('3').press('=');
assertEq(calc.display, '5', 'Calculator 2+3=5');

// 手机立即连算：2+3×4=20（按顺序，非优先级）
calc = Calculator.initial().press('2').press('+').press('3').press('×').press('4').press('=');
assertEq(calc.display, '20', 'Calculator 连算 2+3×4=20 (按顺序)');

// 连续运算符替换
calc = Calculator.initial().press('5').press('+').press('×');
assertEq(calc.display, '5', 'Calculator 连续运算符替换后 display');
// 检查运算符被替换
const replaced = calc.press('3').press('=');
assertEq(replaced.display, '15', 'Calculator 连续运算符替换 5×3=15');

// 缺右值等号不动
calc = Calculator.initial().press('2').press('+').press('=');
assertEq(calc.display, '2', 'Calculator 缺右值等号不动 2+');

// 结果后数字重开
calc = Calculator.initial().press('2').press('+').press('3').press('=').press('7');
assertEq(calc.display, '7', 'Calculator 结果后数字重开');

// 运算符精确续算
calc = Calculator.initial().press('2').press('+').press('3').press('=').press('×').press('4').press('=');
assertEq(calc.display, '20', 'Calculator 结果后续算 5×4=20');

// 除零中文提示
calc = Calculator.initial().press('5').press('÷').press('0').press('=');
assertEq(calc.display, '不能除以 0', 'Calculator 除零提示');
// 除零后数字恢复（error 状态为私有，通过行为验证）
calc = calc.press('7');
assertEq(calc.display, '7', 'Calculator 除零后数字恢复');

// 除零后 AC 恢复
calc = Calculator.initial().press('5').press('÷').press('0').press('=').press('AC');
assertEq(calc.display, '0', 'Calculator 除零后 AC 恢复');

// 小数点输入
calc = Calculator.initial().press('3').press('.').press('1').press('4');
assertEq(calc.display, '3.14', 'Calculator 小数点输入 3.14');

// 重复小数点忽略
calc = calc.press('.');
assertEq(calc.display, '3.14', 'Calculator 重复小数点忽略');

// ± 符号切换
calc = Calculator.initial().press('5').press('±');
assertEq(calc.display, '-5', 'Calculator 正数变负');
calc = calc.press('±');
assertEq(calc.display, '5', 'Calculator 负数变正');

// ⌫ 退格
calc = Calculator.initial().press('1').press('2').press('3').press('⌫');
assertEq(calc.display, '12', 'Calculator 退格删除末位');

// 退格到空
calc = Calculator.initial().press('5').press('⌫');
assertEq(calc.display, '0', 'Calculator 退格到空显示0');

// 减法
calc = Calculator.initial().press('1').press('0').press('−').press('3').press('=');
assertEq(calc.display, '7', 'Calculator 10−3=7');

// 除法
calc = Calculator.initial().press('1').press('0').press('÷').press('4').press('=');
assertEq(calc.display, '2.5', 'Calculator 10÷4=2.5');

// 复杂连算：1+2+3+4=10
calc = Calculator.initial().press('1').press('+').press('2').press('+').press('3').press('+').press('4').press('=');
assertEq(calc.display, '10', 'Calculator 连加 1+2+3+4=10');

// 精度测试：0.1+0.2=0.3
calc = Calculator.initial().press('0').press('.').press('1').press('+').press('0').press('.').press('2').press('=');
assertEq(calc.display, '0.3', 'Calculator 精确 0.1+0.2=0.3');

// 负数输入
calc = Calculator.initial().press('±').press('5').press('+').press('3').press('=');
assertEq(calc.display, '-2', 'Calculator -5+3=-2');

// 表达式构建验证
calc = Calculator.initial().press('2').press('+').press('3');
assert(calc.expression.includes('2') && calc.expression.includes('+') && calc.expression.includes('3'), 'Calculator expression 包含操作数');

for (const [keys, expected] of [
  ['1÷3=×3=', '1'], ['1÷3×3=', '1'], ['1÷3=±×3=', '-1'],
  ['4÷0+', '不能除以 0'], ['5×±2=', '-10'], ['0007', '7'],
  ['9007199254740993+1=', '9007199254740994'], ['5+2=7+1=', '8']
]) {
  assertEq([...keys].reduce((s, k) => s.press(k), Calculator.initial()).display, expected, keys);
}

console.log('\n=== 测试总结 ===');
console.log(`通过: ${passed}, 失败: ${failed}`);
if (failed > 0) {
  process.exit(1);
}
