import { BinaryOperator } from '../model/BinaryOperator';

export enum Action {
  InputDecimal,
  ToggleSign,
  Backspace,
  Clear,
  Evaluate
}

export class InputDigit {
  readonly digit: number;

  constructor(digit: number) {
    if (!Number.isInteger(digit) || digit < 0 || digit > 9) {
      throw new Error('输入数字必须是 0 到 9 的整数');
    }
    this.digit = digit;
  }
}

export class SelectOperator {
  readonly operator: BinaryOperator;

  constructor(operator: BinaryOperator) {
    this.operator = operator;
  }
}

export type CalculatorEvent =
  | Action
  | InputDigit
  | SelectOperator;