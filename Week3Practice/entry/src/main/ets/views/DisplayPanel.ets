/**
 * 显示屏：父页面以 @Prop 传入算式与当前值（只读展示）。
 * 长数字逐步缩小字号并右对齐。
 */
import { CalculatorTheme } from './CalculatorTheme';

@Component
export struct DisplayPanel {
  @Prop expression: string;
  @Prop display: string;

  private valueFontSize(): number {
    const len: number = this.display.length;
    if (len <= 9) {
      return 52;
    }
    if (len <= 12) {
      return 32;
    }
    if (len <= 16) {
      return 26;
    }
    return 20;
  }

  build() {
    Column({ space: 10 }) {
      Text(this.expression.length > 0 ? this.expression : ' ')
        .fontSize(18)
        .fontColor(CalculatorTheme.expressionColor)
        .maxLines(2)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .width('100%')
        .textAlign(TextAlign.End)
        .height(46)

      Text(this.display.length > 0 ? this.display : '0')
        .fontSize(this.valueFontSize())
        .fontWeight(FontWeight.Medium)
        .fontColor(CalculatorTheme.resultColor)
        .maxLines(1)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .width('100%')
        .height(64)
        .textAlign(TextAlign.End)
    }
    .width('100%')
    .height('29%')
    .justifyContent(FlexAlign.End)
    .padding({ left: 16, right: 16, top: 10, bottom: 10 })
    .alignItems(HorizontalAlign.End);
  }
}
