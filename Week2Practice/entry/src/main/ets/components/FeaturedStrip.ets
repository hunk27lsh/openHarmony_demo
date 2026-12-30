import { Game } from '../models/Game';

/** 本周精选横向滑动条：迷你封面卡片横排，纯展示、无交互事件。 */
@Component
export struct FeaturedStrip {
  @Require games: Game[];

  @Builder
  featuredCard(game: Game) {
    Column() {
      Image(game.cover)
        .width('100%')
        .height(102)
        .objectFit(ImageFit.Cover)
        .id('featured-cover-' + game.id)

      Column({ space: 4 }) {
        Text(game.title)
          .fontSize(15)
          .fontWeight(FontWeight.Bold)
          .fontColor('#F1F7FA')
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })

        Text(game.studio)
          .fontSize(11)
          .fontColor('#93B0C5')
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
      }
      .width('100%')
      .padding({ left: 12, right: 10, top: 9, bottom: 10 })
      .alignItems(HorizontalAlign.Start)
    }
    .width(152)
    .height(174)
    .borderRadius(18)
    .clip(true)
    .backgroundColor('#102A3D')
    .border({ width: 1, color: '#1B3B50' })
    .id('featured-card-' + game.id)
  }

  build() {
    Column({ space: 12 }) {
      Row() {
        Text('本周精选')
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .fontColor('#F3F8FA')

        Blank()

        Text('滑动探索  ›')
          .fontSize(12)
          .fontColor('#63D9CD')
      }
      .width('100%')

      Scroll() {
        Row({ space: 12 }) {
          ForEach(this.games, (game: Game) => this.featuredCard(game), (game: Game) => game.id)
        }
        .padding({ right: 4 })
      }
      .width('100%')
      .height(176)
      .scrollable(ScrollDirection.Horizontal)
      .scrollBar(BarState.Off)
      .edgeEffect(EdgeEffect.None)
      .id('featured-scroll')
    }
    .width('100%')
    .alignItems(HorizontalAlign.Start)
  }
}