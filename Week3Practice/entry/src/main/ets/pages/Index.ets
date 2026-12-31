import { hilog } from '@kit.PerformanceAnalysisKit';
import { CalculatorVM } from '../viewmodel/CalculatorVM';
import { DisplayPanel } from '../views/DisplayPanel';
import { CalculatorBoard } from '../views/CalculatorBoard';

@Entry
@Component
struct Index {
  @State snapshot: CalculatorVM = new CalculatorVM();

  onPageShow(): void {
    hilog.info(0x0000, 'Calculator', 'Index page shown');
  }

  onPageHide(): void {
    hilog.info(0x0000, 'Calculator', 'Index page hidden');
  }

  build() {
    Column() {
      DisplayPanel({ expression: this.snapshot.expression, display: this.snapshot.display })
      CalculatorBoard({ snapshot: $snapshot })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#0F1B2A')
    .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP, SafeAreaEdge.BOTTOM])
  }
}
