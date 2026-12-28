import { common } from '@kit.AbilityKit';
import { Album, ALBUMS, INITIAL_COUNT } from '../model/Albums';
import { Displaying } from './Displaying';
import { Selection } from './Selection';

@Entry
@Component
struct Index {
  @Provide paths: NavPathStack = new NavPathStack();
  @State albums: Album[] = ALBUMS.slice(0, INITIAL_COUNT);
  private availableAlbums: Album[] = ALBUMS.slice(INITIAL_COUNT);
  @State exitFailed: boolean = false;

  private async exitPlayer(): Promise<void> {
    const context = this.getUIContext().getHostContext() as common.UIAbilityContext;
    try {
      await context.terminateSelf();
    } catch {
      this.exitFailed = true;
    }
  }

  @Builder
  destination(name: string, album: Album) {
    if (name === 'Selection') {
      Selection({ albums: $albums, availableAlbums: this.availableAlbums })
    } else if (name === 'Displaying') {
      Displaying({ album: album })
    }
  }

  @Builder
  glassButton(label: string, icon: Resource, primary: boolean, action: () => void) {
    Button({ type: ButtonType.Capsule }) {
      Row({ space: 10 }) {
        SymbolGlyph(icon)
          .fontSize(18)
          .fontColor([primary ? '#123F50' : '#FFFFFF'])
        Text(label)
          .fontWeight(FontWeight.Medium)
          .fontSize(18)
          .fontColor(primary ? '#123F50' : '#FFFFFF')
      }
    }
    .width('100%')
    .height(52)
    .backgroundColor(primary ? '#D9FFFFFF' : '#21FFFFFF')
    .backdropBlur(10)
    .border({ width: 1, color: primary ? '#CCFFFFFF' : '#61FFFFFF' })
    .accessibilityText(label)
    .onClick(action)
  }

  build() {
    Navigation(this.paths) {
      Stack() {
        Image($r('app.media.home_backdrop'))
          .width('100%')
          .height('100%')
          .objectFit(ImageFit.Cover)

        Column({ space: 10 }) {
          SymbolGlyph($r('sys.symbol.camera_aperture'))
            .fontSize(42)
            .fontColor(['#EBFFFFFF'])
          Text('图片播放器')
            .fontWeight(FontWeight.Bold)
            .fontSize(38)
            .letterSpacing(3)
            .fontColor('#F2FFFFFF')
            .textShadow({ radius: 14, color: '#40103348', offsetY: 3 })
          Text('FRAME PLAYER')
            .letterSpacing(4)
            .fontSize(11)
            .fontWeight(FontWeight.Medium)
            .fontColor('#D9FFFFFF')
        }
        .position({ x: '50%', y: '33%' })
        .markAnchor({ x: '50%', y: '50%' })

        Column({ space: 16 }) {
          this.glassButton('开始', $r('sys.symbol.play_fill'), true, () => {
            if (this.paths.size() === 0) {
              this.paths.pushPathByName('Selection', undefined);
            }
          })
          this.glassButton('退出', $r('sys.symbol.power'), false, () => this.exitPlayer())
          if (this.exitFailed) {
            Text('退出失败，请重试').fontColor(Color.White).fontSize(14)
          }
        }
        .width('58%')
        .constraintSize({ maxWidth: 300 })
        .position({ x: '50%', y: '67%' })
        .markAnchor({ x: '50%', y: '50%' })
      }
      .width('100%')
      .height('100%')
      .linearGradient({ direction: GradientDirection.Bottom, colors: [['#102E48', 0], ['#0B273F', 1]] })
      .expandSafeArea([SafeAreaType.SYSTEM])
    }
    .mode(NavigationMode.Stack)
    .hideTitleBar(true)
    .systemBarStyle({ statusBarContentColor: '#FFFFFF' })
    .navDestination(this.destination)
  }
}
