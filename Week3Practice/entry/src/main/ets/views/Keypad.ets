/**
 * 键盘配置驱动渲染，不依赖视图模型、不读取计算状态。
 * 每个键位声明 key、文案、样式与是否跨列；0 占两列。
 */
import { CalculatorTheme } from './CalculatorTheme';

export type KeyKind = 'function' | 'digit' | 'operator' | 'equals';

export interface KeyConfig {
  readonly key: string;
  readonly label: string;
  readonly kind: KeyKind;
  readonly wide?: boolean;
}

export const KEYPAD_KEYS: KeyConfig[] = [
  { key: 'AC', label: 'AC', kind: 'function' },
  { key: '±', label: '±', kind: 'function' },
  { key: '⌫', label: '⌫', kind: 'function' },
  { key: '÷', label: '÷', kind: 'operator' },
  { key: '7', label: '7', kind: 'digit' },
  { key: '8', label: '8', kind: 'digit' },
  { key: '9', label: '9', kind: 'digit' },
  { key: '×', label: '×', kind: 'operator' },
  { key: '4', label: '4', kind: 'digit' },
  { key: '5', label: '5', kind: 'digit' },
  { key: '6', label: '6', kind: 'digit' },
  { key: '−', label: '−', kind: 'operator' },
  { key: '1', label: '1', kind: 'digit' },
  { key: '2', label: '2', kind: 'digit' },
  { key: '3', label: '3', kind: 'digit' },
  { key: '+', label: '+', kind: 'operator' },
  { key: '0', label: '0', kind: 'digit', wide: true },
  { key: '.', label: '.', kind: 'digit' },
  { key: '=', label: '=', kind: 'equals' }
];

@Component
export struct Keypad {
  onKey: (key: string) => void = () => {};

  private keyBackground(kind: KeyKind): string {
    switch (kind) {
      case 'function':
        return CalculatorTheme.functionKeyBackground;
      case 'operator':
        return CalculatorTheme.operatorKeyBackground;
      case 'equals':
        return CalculatorTheme.equalsKeyBackground;
      case 'digit':
        return CalculatorTheme.digitKeyBackground;
    }
  }

  private keyFontColor(kind: KeyKind): string {
    switch (kind) {
      case 'operator':
        return CalculatorTheme.operatorKeyColor;
      case 'equals':
        return CalculatorTheme.equalsKeyColor;
      default:
        return CalculatorTheme.normalKeyColor;
    }
  }

  build() {
    Grid() {
      ForEach(KEYPAD_KEYS, (item: KeyConfig) => {
        GridItem() {
          Button(item.label)
            .type(ButtonType.Normal)
            .width('100%')
            .height('100%')
            .backgroundColor(this.keyBackground(item.kind))
            .fontColor(this.keyFontColor(item.kind))
            .fontSize(item.label.length > 1 ? 20 : 24)
            .fontWeight(FontWeight.Medium)
            .borderRadius(14)
            .onClick(() => {
              this.onKey(item.key);
            });
        }
        .columnStart(item.wide ? 0 : undefined)
        .columnEnd(item.wide ? 1 : undefined)
      }, (item: KeyConfig) => item.key)
    }
    .columnsTemplate('1fr 1fr 1fr 1fr')
    .rowsTemplate('1fr 1fr 1fr 1fr 1fr')
    .columnsGap(10)
    .rowsGap(10)
    .padding({ left: 14, right: 14, top: 14, bottom: 14 })
    .width('100%')
    .height('100%');
  }
}
