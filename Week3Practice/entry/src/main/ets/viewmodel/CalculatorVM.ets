import { Calculator, CalculatorPhase } from '../model/Calculator';
import { BinaryOperator } from '../model/BinaryOperator';
import { Action, CalculatorEvent, InputDigit, SelectOperator } from './CalculatorEvent';

export class CalculatorVM {
  private readonly state: Calculator;
  readonly display: string;
  readonly expression: string;

  constructor(state: Calculator = Calculator.initial(), expression: string = '') {
    /*
     * 算式优先沿用调用方传入的文本，空串时按当前状态统一派生；
     * 普通按键产生的新算式也走这里，避免多处重复排版逻辑。
     */
    this.state = state;
    this.display = this.formatDisplay(state);
    this.expression = expression !== '' ? expression : this.formatFormula(state);
  }

  dispatch(event: CalculatorEvent): CalculatorVM {
    /*
     * 事件驱动入口：状态未变化时返回自身，否则按下一状态构造新算式。
     */
    const next = this.nextState(event);
    if (next === this.state) {
      return this;
    }
    return new CalculatorVM(next, this.nextExpression(event, next));
  }

  private nextState(event: CalculatorEvent): Calculator {
    if (event instanceof InputDigit) {
      return this.state.inputDigit(event.digit);
    }
    if (event instanceof SelectOperator) {
      return this.state.selectOperator(event.operator);
    }
    switch (event) {
      case Action.InputDecimal:
        return this.state.inputDecimal();
      case Action.ToggleSign:
        return this.state.toggleSign();
      case Action.Backspace:
        return this.state.backspace();
      case Action.Clear:
        return Calculator.initial();
      case Action.Evaluate:
        return this.state.evaluate();
      default:
        return this.state;
    }
  }

  private nextExpression(event: CalculatorEvent, next: Calculator): string {
    /*
     * 错误态沿用旧算式；等号得到结果时在旧算式后补 " ="，其余返回空串，
     * 由构造器按下一状态统一派生，不在此重复格式化。
     */
    if (next.phase === CalculatorPhase.Error) {
      return this.expression;
    }
    if (event === Action.Evaluate && next.phase === CalculatorPhase.ShowingResult) {
      return `${this.expression} =`;
    }
    return '';
  }

  private formatDisplay(state: Calculator): string {
    if (state.phase === CalculatorPhase.Error) {
      return '不能除以 0';
    }
    return state.input !== '' ? state.input : state.value.display();
  }

  private formatFormula(state: Calculator): string {
    return state.operator !== null
      ? `${state.value.display()} ${symbol(state.operator)} ${state.input}`
      : '';
  }

  press(key: string): CalculatorVM {
    /*
     * 临时保留字符串按键入口，供旧界面编译；下一步删除。
     */
    if (key === 'AC') {
      return this.dispatch(Action.Clear);
    }
    if (key.length === 1 && key >= '0' && key <= '9') {
      return this.dispatch(new InputDigit(Number(key)));
    }
    switch (key) {
      case '.':
        return this.dispatch(Action.InputDecimal);
      case '⌫':
        return this.dispatch(Action.Backspace);
      case '±':
        return this.dispatch(Action.ToggleSign);
      case '+':
        return this.dispatch(new SelectOperator(BinaryOperator.Add));
      case '−':
        return this.dispatch(new SelectOperator(BinaryOperator.Subtract));
      case '×':
        return this.dispatch(new SelectOperator(BinaryOperator.Multiply));
      case '÷':
        return this.dispatch(new SelectOperator(BinaryOperator.Divide));
      case '=':
        return this.dispatch(Action.Evaluate);
      default:
        return this;
    }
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
