// Second.ets
import { BusinessError } from '@kit.BasicServicesKit';

@Entry
@Component
struct Second {
  @State message: string = 'Hi there';

  build() {
    RelativeContainer() {
        Text(this.message)
          .fontSize(50)
          .fontWeight(FontWeight.Bold)
          .alignRules({
          center: { anchor: '__container__', align: VerticalAlign.Center },
          middle: { anchor: '__container__', align: HorizontalAlign.Center }
          })
        Button() {
          Text('Back')
            .fontSize(30)
            .fontWeight(FontWeight.Bold)
        }
        .type(ButtonType.Capsule)
        .margin({
        top: 10
      })
      .backgroundColor('#0D9FFB')
      .width('40%')
      .height('5%')
        .onClick(() => {
            this.handleBack();
        }
        )
      }
    .width('100%')
    .height('100%')
  }
  /*
  * 这里之前按照教程中的代码preview的时候，我发现如果从Second进入preview会出现
  * 无法返回Index.ets的bug，我之前通过将Second router的写法改为和Index.ets相同
  * 解决了这个问题，不过这样程序表现会有差异。
  * 因此我想要添加一个相关的检查，能够在router.back无法起作用的时候采取另一种方式返回。
  * 和AI询问的过程中它建议我封装函数，我后面又发现有很多种写法，所以不知道最后代码风格
  * 要求是什么样的。
  */
  private handleBack(): void {
    const router = this.getUIContext().getRouter();

    if (router.getStackSize() > 1) {
      try {
        router.back();
        return;
      } catch (err) {
        this.logError('return to the previous page', err as BusinessError);
      }
    }

    router.replaceUrl({ url: 'pages/Index' }).catch((err: BusinessError) => {
      this.logError('replace with Index', err);
    });
  }

  private logError(action: string, err: BusinessError): void {
    console.error(`Failed to ${action}. Code is ${err.code}, message is ${err.message}`);
  }
}