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
      DisplayPanel({ expression: this.snapshot.expression, display: this.snapshot.display })
      CalculatorBoard({ snapshot: $snapshot })
    }
    .width('100%')
    .height('100%')
    .backgroundColor(CalculatorTheme.pageBackground)
    .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP, SafeAreaEdge.BOTTOM])
  }
}
