import { AlbumHeader } from '../components/AlbumHeader';
import { Album } from '../model/Albums';

@Component
export struct Displaying {
  @Require album: Album;
  @State private current: number = 0;
  @State private previewing: boolean = false;
  private visible: boolean = false;
  private timer: number = -1;

  // 远左、近左、中心、近右、远右；每张图都留出可点的部分。
  private centers: string[] = ['11%', '23.5%', '50%', '76.5%', '89%'];
  private sizes: string[] = ['50%', '29%', '18%'];

  private offsetOf(index: number): number {
    const count = this.album.images.length;
    const forward = (index - this.current + count) % count;
    // 取最短环形距离。偶数张时，正好相对的那张只放在右侧。
    return forward > count / 2 ? forward - count : forward;
  }

  private stop(): void {
    if (this.timer !== -1) {
      clearInterval(this.timer);
      this.timer = -1;
    }
  }

  private play(): void {
    this.stop();
    if (!this.visible || this.previewing || this.album.images.length < 2) {
      return;
    }
    this.timer = setInterval(() => {
      this.current = (this.current + 1) % this.album.images.length;
    }, 3000);
  }

  private closePreview(): void {
    this.previewing = false;
    this.play();
  }

  @Builder
  carousel() {
    Stack() {
      ForEach(this.album.images, (image: Resource, index: number) => {
        if (Math.abs(this.offsetOf(index)) <= 2) {
          Image(image)
            .objectFit(ImageFit.Cover)
            .aspectRatio(1)
            .borderRadius(16)
            .shadow({ radius: 16, offsetY: 6, color: '#30203D4B' })
            .markAnchor({ x: '50%', y: '50%' })
            .position({ x: this.centers[this.offsetOf(index) + 2], y: '50%' })
            .width(this.sizes[Math.abs(this.offsetOf(index))])
            .animation({ duration: 420, curve: Curve.EaseInOut })
            .zIndex(3 - Math.abs(this.offsetOf(index)))
            .draggable(false)
            .accessibilityText(`查看第 ${index + 1} 张图片`)
            .onTouch((event: TouchEvent) => {
              // 按下就暂停，避免刚好在抬手前切换图片。取消触摸时也要恢复。
              if (event.type === TouchType.Down) {
                this.stop();
              } else if (event.type === TouchType.Up || event.type === TouchType.Cancel) {
                this.play();
              }
            })
            .onClick(() => {
              this.stop();
              this.current = index;
              this.previewing = true;
            })
        }
      }, (_image: Resource, index: number) => index.toString())
    }
    .width('100%')
    .aspectRatio(2)
  }

  @Builder
  player() {
    Stack() {
      Column() {
        AlbumHeader({
          title: this.album.name,
          count: `${this.album.images.length > 0 ? this.current + 1 : 0} / ${this.album.images.length}`
        })
        Blank()
        if (this.album.images.length > 0) {
          Row({ space: 6 }) {
            SymbolGlyph($r('sys.symbol.arrow_up_left_and_arrow_down_right'))
              .fontSize(15)
              .fontColor(['#607C86'])
            Text('轻点图片查看大图')
              .fontSize(14)
              .fontColor('#607C86')
          }
          .margin({ bottom: '12%' })
        }
      }
      .width('100%')
      .height('100%')

      if (this.album.images.length === 0) {
        Text('暂无图片').fontColor('#607C86')
      } else {
        this.carousel()
      }
    }
    .width('100%')
    .height('100%')
  }

  build() {
    NavDestination() {
      if (this.previewing) {
        Image(this.album.images[this.current])
          .width('100%')
          .height('100%')
          .objectFit(ImageFit.Contain)
          .draggable(false)
          .accessibilityText('返回缩略图')
          .onClick(() => this.closePreview())
      } else {
        this.player()
      }
    }
    .hideTitleBar(true)
    .backgroundColor(Color.White)
    .systemBarStyle({ statusBarContentColor: '#193B49' })
    .onShown(() => {
      this.visible = true;
      this.play();
    })
    .onHidden(() => {
      this.visible = false;
      this.stop();
    })
    .onBackPressed(() => {
      if (!this.previewing) {
        return false;
      }
      this.closePreview();
      return true;
    })
  }
}
