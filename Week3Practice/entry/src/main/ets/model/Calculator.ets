import { Rational } from './Rational';
import { BinaryOperator } from './BinaryOperator';

export enum CalculatorPhase {
  EnteringNumber,
  WaitingForOperand,
  ShowingResult,
  Error
}

export class Calculator {
  readonly phase: CalculatorPhase;
  readonly value: Rational;
  readonly operator: BinaryOperator | null;
  readonly input: string;

  private constructor(
    phase: CalculatorPhase,
    value: Rational,
    operator: BinaryOperator | null = null,
    input: string = ''
  ) {
    this.phase = phase;
    this.value = value;
    this.operator = operator;
    this.input = input;
  }

  static initial(): Calculator {
    return new Calculator(CalculatorPhase.ShowingResult, Rational.parse('0'));
  }

  inputDigit(digit: number): Calculator {
    /*
     * 结果或错误态下输入数字会重开；待执行态输入仍保留左值与运算符。
     */
    if (this.phase === CalculatorPhase.Error || this.phase === CalculatorPhase.ShowingResult) {
      return new Calculator(CalculatorPhase.EnteringNumber, Rational.parse('0'), null, digit.toString());
    }
    if (this.phase === CalculatorPhase.WaitingForOperand) {
      return this.edit(digit.toString());
    }
    return this.edit(this.leadingZero + digit.toString());
  }

  inputDecimal(): Calculator {
    if (this.phase === CalculatorPhase.Error) {
      return this;
    }
    if (this.phase === CalculatorPhase.ShowingResult) {
      return new Calculator(CalculatorPhase.EnteringNumber, Rational.parse('0'), null, '0.');
    }
    if (this.phase === CalculatorPhase.WaitingForOperand) {
      return this.edit('0.');
    }
    return this.input.includes('.') ? this : this.edit(this.input + '.');
  }

  backspace(): Calculator {
    if (this.phase === CalculatorPhase.ShowingResult) {
      return Calculator.initial();
    }
    if (this.phase !== CalculatorPhase.EnteringNumber) {
      return this;
    }
    const shortened = this.input.slice(0, -1);
    return this.edit(!shortened || shortened === '-' ? '0' : shortened);
  }

  toggleSign(): Calculator {
    if (this.phase === CalculatorPhase.Error) {
      return this;
    }
    if (this.phase === CalculatorPhase.WaitingForOperand) {
      return this.edit('-0');
    }
    if (this.phase === CalculatorPhase.ShowingResult) {
      if (this.value.isZero()) {
        return this.edit('-0');
      }
      return new Calculator(CalculatorPhase.ShowingResult, this.value.negate());
    }
    return this.edit(this.input.startsWith('-') ? this.input.slice(1) : '-' + this.input);
  }

  selectOperator(operator: BinaryOperator): Calculator {
    return this.evaluateWith(operator);
  }

  evaluate(): Calculator {
    if (this.operator === null) {
      return this;
    }
    return this.evaluateWith(null);
  }

  private evaluateWith(next: BinaryOperator | null): Calculator {
    /*
     * 等号传 null，运算符传下一符号；首个操作数直接取输入，
     * 已有待执行符时先检查除零，再计算并转入下一状态。
     */
    if (this.phase === CalculatorPhase.Error) {
      return this;
    }
    if (this.input === '') {
      if (next === null) {
        return this;
      }
      return new Calculator(CalculatorPhase.WaitingForOperand, this.value, next);
    }
    const right = Rational.parse(this.input);
    if (this.operator === null) {
      if (next === null) {
        return new Calculator(CalculatorPhase.ShowingResult, right);
      }
      return new Calculator(CalculatorPhase.WaitingForOperand, right, next);
    }
    if (this.operator === BinaryOperator.Divide && right.isZero()) {
      return new Calculator(CalculatorPhase.Error, this.value, this.operator, this.input);
    }
    const result = this.apply(right);
    if (next === null) {
      return new Calculator(CalculatorPhase.ShowingResult, result);
    }
    return new Calculator(CalculatorPhase.WaitingForOperand, result, next);
  }

  private apply(right: Rational): Rational {
    switch (this.operator) {
      case BinaryOperator.Add:
        return this.value.add(right);
      case BinaryOperator.Subtract:
        return this.value.sub(right);
      case BinaryOperator.Multiply:
        return this.value.mul(right);
      case BinaryOperator.Divide:
        return this.value.div(right);
      default:
        return this.value;
    }
  }

  private get leadingZero(): string {
    return this.input.replace(/^(-?)0$/, '$1');
  }

  private edit(text: string): Calculator {
    return new Calculator(CalculatorPhase.EnteringNumber, this.value, this.operator, text);
  }
}
