import { Calculator } from '../model/Calculator';

export class CalculatorVM {
  private readonly state: Calculator;
  readonly display: string;
  readonly expression: string;

  constructor(state: Calculator = Calculator.initial()) {
    this.state = state;
    this.display = state.display;
    this.expression = state.expression === state.display ? '' : state.expression;
  }

  press(key: string): CalculatorVM {
    return new CalculatorVM(this.state.press(key));
  }
}
