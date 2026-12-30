import { Game } from '../models/Game';
import { GameCard } from './GameCard';

/** 展厅标题栏高度（vp）*/
const HEADER_HEIGHT: number = 48;

/**
 * 嵌套滚动响应区域：标题栏区域 + 整个 WaterFlow 区域。
 * 非交互组头复用瀑布流的嵌套滚动区域。
 */
const NESTED_SCROLL_RESPONSE_REGION: Rectangle[] = [
  { x: 0, y: 0, width: '100%', height: '100%' },
  { x: 0, y: -HEADER_HEIGHT, width: '100%', height: HEADER_HEIGHT }
];

/** 只读数据源适配器：包装不可变游戏数组供 LazyForEach 使用。 */
class GameDataSource implements IDataSource {
  private games: Game[];

  constructor(games: Game[]) {
    this.games = games;
  }

  totalCount(): number {
    return this.games.length;
  }

  getData(index: number): Game {
    return this.games[index];
  }

  // 只读数据源：无数据变更，监听器注册/注销为空实现。
  registerDataChangeListener(listener: DataChangeListener): void {
  }

  unregisterDataChangeListener(listener: DataChangeListener): void {
  }
}

/** 全部作品瀑布流：非交互标题 + WaterFlow 网格，嵌套滚动上滑接管页面。 */
@Component
export struct GalleryFeed {
  @Require games: Game[];
  private source: GameDataSource = new GameDataSource([]);

  aboutToAppear(): void {
    this.source = new GameDataSource(this.games);
  }

  @Builder
  galleryHeader() {
    Row() {
      Text('全部作品')
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .fontColor('#F3F8FA')

      Blank()

      Text(this.games.length + ' 个作品')
        .fontSize(12)
        .fontWeight(FontWeight.Bold)
        .fontColor('#071A2A')
        .backgroundColor('#63D9CD')
        .borderRadius(99)
        .padding({ left: 10, right: 10, top: 5, bottom: 5 })
    }
    .width('100%')
    .height(HEADER_HEIGHT)
    .padding({ left: 2, right: 2 })
    .alignItems(VerticalAlign.Center)
    .backgroundColor('#071A2A')
    .hitTestBehavior(HitTestMode.BLOCK_DESCENDANTS)
    .id('gallery-header')
  }

  build() {
    ListItemGroup({ header: this.galleryHeader }) {
      ListItem() {
        WaterFlow() {
          LazyForEach(this.source, (game: Game) => {
            FlowItem() {
              GameCard({ game: game })
            }
            .width('100%')
            .id('game-flow-item-' + game.id)
          }, (game: Game) => game.id)
        }
        .width('100%')
        .height(`calc(100% - ${HEADER_HEIGHT}vp)`)
        .columnsTemplate('1fr 1fr')
        .columnsGap(12)
        .rowsGap(12)
        .edgeEffect(EdgeEffect.None)
        .scrollBar(BarState.Off)
        .nestedScroll({
          scrollForward: NestedScrollMode.PARENT_FIRST,
          scrollBackward: NestedScrollMode.SELF_FIRST
        })
        .responseRegion(NESTED_SCROLL_RESPONSE_REGION)
        .id('waterflow')
      }
      .responseRegion(NESTED_SCROLL_RESPONSE_REGION)
    }
    .id('all-works-group')
  }
}