import { Game } from '../models/Game';

/** 展厅游戏卡片：封面 + 标题/文案/工作室，纯展示，无状态、无交互事件。 */
@Component
export struct GameCard {
  @Require game: Game;

  build() {
    Column() {
      Image(this.game.cover)
        .width('100%')
        .aspectRatio(this.game.coverRatio)
        .objectFit(ImageFit.Cover)
        .id('game-cover-' + this.game.id)

      Column({ space: 5 }) {
        Text(this.game.title)
          .fontSize(16)
          .fontWeight(FontWeight.Bold)
          .fontColor('#F2F7FA')
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })

        Text(this.game.tagline)
          .fontSize(12)
          .fontColor('#9DB8CA')
          .maxLines(2)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
          .lineHeight(17)

        Text(this.game.studio)
          .fontSize(10)
          .fontColor('#63D9CD')
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
          .margin({ top: 2 })
      }
      .width('100%')
      .alignItems(HorizontalAlign.Start)
      .padding({ left: 12, right: 12, top: 10, bottom: 12 })
    }
    .width('100%')
    .backgroundColor('#102A3D')
    .borderRadius(18)
    .clip(true)
    .border({ width: 1, color: '#1B3B50' })
    .id('game-card-' + this.game.id)
  }
}