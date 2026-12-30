import { FeaturedBanner } from '../components/FeaturedBanner';
import { FeaturedStrip } from '../components/FeaturedStrip';
import { GalleryFeed } from '../components/GalleryFeed';
import { FEATURED_GAME, FEATURED_GAMES, GAMES } from '../data/GameData';

/** 展厅首页：精选横幅 + 精选横条 + 全部作品瀑布流，单页、无业务状态。 */
@Entry
@Component
struct Index {
  @Builder
  galleryIntro() {
    Column({ space: 5 }) {
      Row({ space: 8 }) {
        Row()
          .width(18)
          .height(2)
          .borderRadius(1)
          .backgroundColor('#63D9CD')

        Text('CAMPUS GAME SHOWCASE')
          .fontSize(10)
          .fontColor('#63D9CD')
          .letterSpacing(1.8)
          .fontWeight(FontWeight.Medium)
      }
      .alignItems(VerticalAlign.Center)

      Text('Game Gallery')
        .fontSize(32)
        .fontWeight(FontWeight.Bold)
        .fontColor('#F3F8FA')

      Text('探索校园独立游戏')
        .fontSize(15)
        .fontColor('#9DB8CA')
    }
    .width('100%')
    .alignItems(HorizontalAlign.Start)
    .padding({ top: 14, bottom: 2 })
  }

  build() {
    List({ space: 16 }) {
      ListItem() {
        this.galleryIntro()
      }

      ListItem() {
        FeaturedBanner({ game: FEATURED_GAME })
      }

      ListItem() {
        FeaturedStrip({ games: FEATURED_GAMES })
      }

      GalleryFeed({ games: GAMES })
    }
    .width('100%')
    .height('100%')
    .padding({ left: 16, right: 16 })
    .backgroundColor('#071A2A')
    .sticky(StickyStyle.Header)
    .edgeEffect(EdgeEffect.None)
    .scrollBar(BarState.Off)
    .id('gallery-list')
  }
}