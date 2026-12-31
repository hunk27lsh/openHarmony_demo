import { Calculator, CalculatorPhase } from '../model/Calculator';
import { BinaryOperator } from '../model/BinaryOperator';

export class CalculatorVM {
  private readonly state: Calculator;
  readonly display: string;
  readonly expression: string;

  constructor(state: Calculator = Calculator.initial(), expression: string = '') {
    this.state = state;
    this.display = this.formatDisplay(state);
    this.expression = expression !== '' ? expression : this.formatExpression(state);
  }

  press(key: string): CalculatorVM {
    /*
     * 临时保留字符串按键入口，供本步界面编译；下一步换 dispatch。
     */
    const nextState = this.nextState(key);
    if (nextState === this.state) {
      return this;
    }
    return new CalculatorVM(nextState, this.nextExpression(key, nextState));
  }

  private nextState(key: string): Calculator {
    if (key === 'AC') {
      return Calculator.initial();
    }
    if (key.length === 1 && key >= '0' && key <= '9') {
      return this.state.inputDigit(Number(key));
    }
    switch (key) {
      case '.':
        return this.state.inputDecimal();
      case '⌫':
        return this.state.backspace();
      case '±':
        return this.state.toggleSign();
      case '+':
        return this.state.selectOperator(BinaryOperator.Add);
      case '−':
        return this.state.selectOperator(BinaryOperator.Subtract);
      case '×':
        return this.state.selectOperator(BinaryOperator.Multiply);
      case '÷':
        return this.state.selectOperator(BinaryOperator.Divide);
      case '=':
        return this.state.evaluate();
      default:
        return this.state;
    }
  }

  private nextExpression(key: string, next: Calculator): string {
    /*
     * 按前后状态保留算式：等号与除零沿用旧式，结果变号或重置时清空。
     */
    if (next.phase === CalculatorPhase.Error) {
      return this.state.phase === CalculatorPhase.Error
        ? this.expression
        : this.formatFormula(this.state);
    }
    if (next.phase === CalculatorPhase.ShowingResult) {
      if (
        key === '=' &&
        this.state.phase === CalculatorPhase.EnteringNumber &&
        this.state.input !== ''
      ) {
        return `${this.formatFormula(this.state)} =`;
      }
      if (key === '±' || key === '⌫' || key === 'AC') {
        return '';
      }
      return this.expression;
    }
    if (next.operator !== null) {
      return `${next.value.display()} ${symbol(next.operator)} ${next.input}`;
    }
    return '';
  }

  private formatDisplay(state: Calculator): string {
    if (state.phase === CalculatorPhase.Error) {
      return '不能除以 0';
    }
    return state.input !== '' ? state.input : state.value.display();
  }

  private formatExpression(state: Calculator): string {
    return state.operator !== null ? this.formatFormula(state) : '';
  }

  private formatFormula(state: Calculator): string {
    if (state.operator !== null) {
      return `${state.value.display()} ${symbol(state.operator)} ${state.input}`;
    }
    return state.input !== '' ? state.input : state.value.display();
  }
}

function symbol(operator: BinaryOperator): string {
  switch (operator) {
    case BinaryOperator.Add:
      return '+';
    case BinaryOperator.Subtract:
      return '−';
    case BinaryOperator.Multiply:
      return '×';
    case BinaryOperator.Divide:
      return '÷';
    default:
      return '';
  }
}
