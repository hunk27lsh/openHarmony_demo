import { hilog } from '@kit.PerformanceAnalysisKit';
import { CalculatorVM } from '../viewmodel/CalculatorVM';
import { Keypad } from './Keypad';

@Component
export struct CalculatorBoard {
  @Link snapshot: CalculatorVM;

  aboutToAppear(): void {
    hilog.info(0x0000, 'CalculatorBoard', 'CalculatorBoard mounted');
  }

  aboutToDisappear(): void {
    hilog.info(0x0000, 'CalculatorBoard', 'CalculatorBoard unmounted');
  }

  build() {
    Column({ space: 16 }) {
      Keypad({
        onKey: (key: string) => {
          this.snapshot = this.snapshot.press(key);
        }
      })
    }
    .width('100%')
    .layoutWeight(1)
  }
}
