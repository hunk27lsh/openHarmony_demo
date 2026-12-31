import { hilog } from '@kit.PerformanceAnalysisKit';
import { CalculatorVM } from '../viewmodel/CalculatorVM';
import { Keypad } from './Keypad';

const LOG_DOMAIN: number = 0x0000;
const LOG_TAG: string = 'CalculatorBoard';

@Component
export struct CalculatorBoard {
  @Link snapshot: CalculatorVM;

  aboutToAppear(): void {
    hilog.info(LOG_DOMAIN, LOG_TAG, 'CalculatorBoard mounted');
  }

  aboutToDisappear(): void {
    hilog.info(LOG_DOMAIN, LOG_TAG, 'CalculatorBoard unmounted');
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
