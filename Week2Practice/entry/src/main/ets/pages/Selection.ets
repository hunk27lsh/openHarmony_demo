import { AlbumHeader } from '../components/AlbumHeader';
import { Album, ALBUMS } from '../model/Albums';

@Component
export struct Selection {
  @Consume paths: NavPathStack;
  @Link albums: Album[];
  private scroller: Scroller = new Scroller();

  private addAlbum(): void {
    if (this.albums.length >= ALBUMS.length) {
      return;
    }
    this.albums.push(ALBUMS[this.albums.length]);
    this.scroller.scrollEdge(Edge.Bottom);
  }

  private moveAlbum(from: number, to: number): void {
    const reordered = this.albums.slice();
    const moved = reordered.splice(from, 1)[0];
    reordered.splice(to, 0, moved);
    this.albums = reordered;
  }

  @Builder
  albumCard(album: Album) {
    Row({ space: 16 }) {
      SymbolGlyph($r('sys.symbol.line_3_horizontal'))
        .fontSize(20)
        .fontColor(['#94ADB4'])

      Column({ space: 8 }) {
        Text(album.name)
          .fontWeight(FontWeight.Medium)
          .fontSize(19)
          .fontColor('#183B49')
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
        Text(`${album.images.length} 张图片`)
          .fontSize(14)
          .fontColor('#637F88')
      }
      .alignItems(HorizontalAlign.Start)
      .layoutWeight(1)

      if (album.images.length > 0) {
        Image(album.images[0])
          .height('100%')
          .aspectRatio(1)
          .objectFit(ImageFit.Cover)
          .borderRadius(13)
          .draggable(false)
      }
    }
    .width('100%')
    .height('100%')
    .padding({ left: 18, right: 12, top: 12, bottom: 12 })
    .backgroundColor(Color.White)
    .borderRadius(20)
    .onClick(() => {
      if (this.paths.size() === 1) {
        this.paths.pushPathByName('Displaying', album);
      }
    })
  }

  build() {
    NavDestination() {
      Column() {
        AlbumHeader({ title: '图片集选择', count: `${this.albums.length} / ${ALBUMS.length}` })
        Text('长按图片集可拖动排序')
          .width('90%')
          .fontSize(14)
          .fontColor('#607C86')
          .margin({ bottom: 18 })

        List({ space: 12, scroller: this.scroller }) {
          ForEach(this.albums, (album: Album) => {
            ListItem() {
              this.albumCard(album)
            }
            .height('17.5%')
          }, (album: Album) => album.name)
          .onMove((from: number, to: number) => this.moveAlbum(from, to))

          if (this.albums.length < ALBUMS.length) {
            ListItem() {
              Button({ type: ButtonType.Normal }) {
                Row({ space: 10 }) {
                  SymbolGlyph($r('sys.symbol.plus')).fontSize(22).fontColor(['#287083'])
                  Text('添加图片集').fontSize(17).fontColor('#287083').fontWeight(FontWeight.Medium)
                }
              }
              .width('100%')
              .height('100%')
              .backgroundColor('#EAF3F4')
              .border({ width: 1, color: '#92B6BC', style: BorderStyle.Dashed, radius: 20 })
              .onClick(() => this.addAlbum())
            }
            .height('17.5%')
          }
        }
        .layoutWeight(1)
        .width('90%')
        .contentEndOffset(16)
        .scrollBar(BarState.Off)
      }
      .width('100%')
      .height('100%')
    }
    .hideTitleBar(true)
    .backgroundColor('#F1F6F7')
    .systemBarStyle({ statusBarContentColor: '#193B49' })
  }
}
