/**
 * 基础键盘的按键配置，事件在这里构造完成，
 * 键盘组件只负责展示与回调，不再解释字符串按键。
 */
import { KeyConfig } from './Keypad';
import { Action, InputDigit, SelectOperator } from '../viewmodel/CalculatorEvent';
import { BinaryOperator } from '../model/BinaryOperator';

export const BASIC_KEYS: KeyConfig[] = [
  { id: 'AC', label: 'AC', event: Action.Clear, kind: 'function' },
  { id: 'toggle', label: '±', event: Action.ToggleSign, kind: 'function' },
  { id: 'backspace', label: '⌫', event: Action.Backspace, kind: 'function' },
  { id: 'divide', label: '÷', event: new SelectOperator(BinaryOperator.Divide), kind: 'operator' },
  { id: '7', label: '7', event: new InputDigit(7), kind: 'digit' },
  { id: '8', label: '8', event: new InputDigit(8), kind: 'digit' },
  { id: '9', label: '9', event: new InputDigit(9), kind: 'digit' },
  { id: 'multiply', label: '×', event: new SelectOperator(BinaryOperator.Multiply), kind: 'operator' },
  { id: '4', label: '4', event: new InputDigit(4), kind: 'digit' },
  { id: '5', label: '5', event: new InputDigit(5), kind: 'digit' },
  { id: '6', label: '6', event: new InputDigit(6), kind: 'digit' },
  { id: 'subtract', label: '−', event: new SelectOperator(BinaryOperator.Subtract), kind: 'operator' },
  { id: '1', label: '1', event: new InputDigit(1), kind: 'digit' },
  { id: '2', label: '2', event: new InputDigit(2), kind: 'digit' },
  { id: '3', label: '3', event: new InputDigit(3), kind: 'digit' },
  { id: 'add', label: '+', event: new SelectOperator(BinaryOperator.Add), kind: 'operator' },
  { id: '0', label: '0', event: new InputDigit(0), kind: 'digit', wide: true },
  { id: 'decimal', label: '.', event: Action.InputDecimal, kind: 'digit' },
  { id: 'equals', label: '=', event: Action.Evaluate, kind: 'equals' }
];