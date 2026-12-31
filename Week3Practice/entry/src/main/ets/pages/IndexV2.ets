import { hilog } from '@kit.PerformanceAnalysisKit';
import { CalculatorVM } from '../viewmodel/CalculatorVM';
import { CalculatorEvent } from '../viewmodel/CalculatorEvent';
import { DisplayPanel } from '../views/DisplayPanel';
import { Keypad } from '../views/Keypad';
import { BASIC_KEYS } from '../views/BasicKeys';
import { CalculatorTheme } from '../views/CalculatorTheme';

const LOG_DOMAIN: number = 0x0000;
const LOG_TAG: string = 'CalculatorV2';

/**
 * V2 对照页面：状态由 @Local snapshot 持有，事件回调里整体替换为新快照。
 * 显示与键盘直接复用 V1 组件，仅传入标量与普通回调，不跨版本传递响应式对象。
 */
@Entry
@ComponentV2
struct IndexV2 {
  @Local snapshot: CalculatorVM = new CalculatorVM();

  onPageShow(): void {
    hilog.info(LOG_DOMAIN, LOG_TAG, 'IndexV2 page shown');
  }

  onPageHide(): void {
    hilog.info(LOG_DOMAIN, LOG_TAG, 'IndexV2 page hidden');
  }

  build() {
    Column() {
      Button('返回')
        .type(ButtonType.Normal)
        .height(36)
        .backgroundColor(CalculatorTheme.functionKeyBackground)
        .fontColor(CalculatorTheme.normalKeyColor)
        .fontSize(16)
        .borderRadius(14)
        .alignSelf(ItemAlign.Start)
        .margin({ left: 16, right: 16, top: 10 })
        .onClick(() => {
          this.getUIContext().getRouter().back();
        })

      DisplayPanel({ expression: this.snapshot.expression, display: this.snapshot.display })

      Column() {
        Keypad({
          keys: BASIC_KEYS,
          onEvent: (event: CalculatorEvent) => {
            this.snapshot = this.snapshot.dispatch(event);
          }
        })
      }
      .width('100%')
      .layoutWeight(1)
    }
    .width('100%')
    .height('100%')
    .backgroundColor(CalculatorTheme.pageBackground)
    .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP, SafeAreaEdge.BOTTOM])
  }
}