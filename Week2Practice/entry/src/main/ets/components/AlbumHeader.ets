@Component
export struct AlbumHeader {
  @Consume paths: NavPathStack;
  title: string = '';
  @Prop count: string;

  build() {
    Row({ space: 12 }) {
      Button({ type: ButtonType.Circle }) {
        SymbolGlyph($r('sys.symbol.chevron_left'))
          .fontSize(21)
          .fontWeight(FontWeight.Medium)
          .fontColor(['#193B49'])
      }
      .width(40)
      .height(40)
      .backgroundColor('#10245462')
      .accessibilityText('返回')
      .onClick(() => this.paths.pop())

      Text(this.title)
        .fontColor('#193B49')
        .fontSize(23)
        .fontWeight(FontWeight.Bold)
        .layoutWeight(1)
        .maxLines(1)
        .textOverflow({ overflow: TextOverflow.Ellipsis })

      Text(this.count)
        .fontSize(14)
        .fontColor('#226677')
        .fontWeight(FontWeight.Medium)
        .backgroundColor('#DFEFF0')
        .borderRadius(16)
        .padding({ left: 12, right: 12, top: 6, bottom: 6 })
    }
    .width('90%')
    .margin({ top: 18, bottom: 12 })
  }
}
