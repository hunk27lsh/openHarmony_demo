import { Game } from '../models/Game';

/** 编辑精选横幅：封面铺底 + 底部渐变 + 精选/工作室胶囊与标题文案，纯展示。 */
@Component
export struct FeaturedBanner {
  @Require game: Game;

  build() {
    Stack({ alignContent: Alignment.BottomStart }) {
      Image(this.game.cover)
        .width('100%')
        .height('100%')
        .objectFit(ImageFit.Cover)
        .id('featured-banner-image')

      Column() {
        Row() {
          Text('编辑精选')
            .fontSize(11)
            .fontWeight(FontWeight.Bold)
            .fontColor('#071A2A')
            .backgroundColor('#F2B880')
            .borderRadius(99)
            .padding({ left: 10, right: 10, top: 4, bottom: 4 })

          Blank()

          Text(this.game.studio)
            .fontSize(11)
            .fontColor('#F2F7FA')
            .backgroundColor('#66071A2A')
            .borderRadius(99)
            .padding({ left: 10, right: 10, top: 4, bottom: 4 })
        }
        .width('100%')

        Blank()

        Column({ space: 6 }) {
          Text(this.game.title)
            .fontSize(26)
            .fontWeight(FontWeight.Bold)
            .fontColor('#F3F8FA')
            .maxLines(1)
            .textOverflow({ overflow: TextOverflow.Ellipsis })

          Text(this.game.tagline)
            .fontSize(13)
            .fontColor('#C8D8E3')
            .maxLines(2)
            .textOverflow({ overflow: TextOverflow.Ellipsis })
        }
        .alignItems(HorizontalAlign.Start)
      }
      .width('100%')
      .height('100%')
      .padding(18)
      .alignItems(HorizontalAlign.Start)
      .linearGradient({
        direction: GradientDirection.Bottom,
        colors: [['#1A071A2A', 0], ['#99071A2A', 0.48], ['#F2071A2A', 1]]
      })
    }
    .width('100%')
    .height(232)
    .borderRadius(24)
    .clip(true)
    .id('featured-banner')
  }
}