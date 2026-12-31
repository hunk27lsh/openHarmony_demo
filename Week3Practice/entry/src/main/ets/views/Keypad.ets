/**
 * 键盘配置驱动渲染，不依赖视图模型、不读取计算状态。
 * 每个键位声明 id、文案、事件、样式与是否跨列；0 占两列。
 */
import { CalculatorTheme } from './CalculatorTheme';
import { CalculatorEvent } from '../viewmodel/CalculatorEvent';

export type KeyKind = 'function' | 'digit' | 'operator' | 'equals';

export interface KeyConfig {
  readonly id: string;
  readonly label: string;
  readonly event: CalculatorEvent;
  readonly kind: KeyKind;
  readonly wide?: boolean;
}

@Component
export struct Keypad {
  keys: KeyConfig[] = [];
  onEvent: (event: CalculatorEvent) => void = () => {};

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
      ForEach(this.keys, (item: KeyConfig) => {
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
              this.onEvent(item.event);
            });
        }
        .columnStart(item.wide ? 0 : undefined)
        .columnEnd(item.wide ? 1 : undefined)
      }, (item: KeyConfig) => item.id)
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
