import { Rational } from './Rational';

export class Calculator {
  private readonly value: Rational;
  private readonly operator: string;
  private readonly input: string;
  private readonly error: boolean;
  readonly display: string;
  readonly expression: string;

  private constructor(
    value: Rational,
    operator: string = '',
    input: string = '',
    history: string = '',
    error: boolean = false
  ) {
    this.value = value;
    this.operator = operator;
    this.input = input;
    this.error = error;
    this.display = error ? '不能除以 0' : (input || value.display());
    this.expression = operator ? `${value.display()} ${operator} ${input}` : (input || history);
  }

  static initial(): Calculator {
    return new Calculator(Rational.parse('0'));
  }

  press(key: string): Calculator {
    if (key === 'AC') {
      return Calculator.initial();
    }
    if (/^[0-9]$/.test(key)) {
      const prefix = this.input.replace(/^(-?)0$/, '$1');
      return this.edit(prefix + key);
    }
    if (this.error) {
      return this;
    }
    switch (key) {
      case '.':
        return this.input.includes('.') ? this : this.edit((this.input || '0') + '.');
      case '⌫':
        {
          if (!this.input) {
            return this.operator ? this : Calculator.initial();
          }
          const shortened = this.input.slice(0, -1);
          return this.edit(shortened === '-' || !shortened ? '0' : shortened);
        }
      case '±':
        if (this.input) {
          return this.edit(this.input.startsWith('-') ? this.input.slice(1) : '-' + this.input);
        }
        if (this.operator || this.value.isZero()) {
          return this.edit('-0');
        }
        return new Calculator(this.value.negate());
      case '+':
      case '−':
      case '×':
      case '÷':
        return this.evaluate(key);
      case '=':
        return this.operator && this.input ? this.evaluate('') : this;
      default:
        return this;
    }
  }

  private edit(text: string): Calculator {
    return new Calculator(this.value, this.operator, text);
  }

  // 等号与下一个运算符共用一次求值；没有新输入时只替换符号。
  private evaluate(next: string): Calculator {
    if (!this.input) {
      return new Calculator(this.value, next);
    }
    const right = Rational.parse(this.input);
    let result = right;
    switch (this.operator) {
      case '+':
        result = this.value.add(right);
        break;
      case '−':
        result = this.value.sub(right);
        break;
      case '×':
        result = this.value.mul(right);
        break;
      case '÷':
        if (right.isZero()) {
          return new Calculator(right, '', '', this.expression, true);
        }
        result = this.value.div(right);
        break;
    }
    return new Calculator(result, next, '', this.expression + ' =');
  }
}
