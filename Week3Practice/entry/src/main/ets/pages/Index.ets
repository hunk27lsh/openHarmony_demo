import { hilog } from '@kit.PerformanceAnalysisKit';
import { CalculatorVM } from '../viewmodel/CalculatorVM';
import { DisplayPanel } from '../views/DisplayPanel';
import { CalculatorBoard } from '../views/CalculatorBoard';
import { CalculatorTheme } from '../views/CalculatorTheme';

const LOG_DOMAIN: number = 0x0000;
const LOG_TAG: string = 'Calculator';

@Entry
@Component
struct Index {
  @State snapshot: CalculatorVM = new CalculatorVM();

  onPageShow(): void {
    hilog.info(LOG_DOMAIN, LOG_TAG, 'Index page shown');
  }

  onPageHide(): void {
    hilog.info(LOG_DOMAIN, LOG_TAG, 'Index page hidden');
  }

  build() {
    Column() {
      Button('打开 V2')
        .type(ButtonType.Normal)
        .height(36)
        .backgroundColor(CalculatorTheme.functionKeyBackground)
        .fontColor(CalculatorTheme.normalKeyColor)
        .fontSize(16)
        .borderRadius(14)
        .alignSelf(ItemAlign.Start)
        .margin({ left: 16, right: 16, top: 10 })
        .onClick(() => {
          this.getUIContext().getRouter().pushUrl({url:'pages/IndexV2'});
        })

      DisplayPanel({ expression: this.snapshot.expression, display: this.snapshot.display })
      CalculatorBoard({ snapshot: $snapshot })
    }
    .width('100%')
    .height('100%')
    .backgroundColor(CalculatorTheme.pageBackground)
    .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP, SafeAreaEdge.BOTTOM])
  }
}
