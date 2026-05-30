
@Builder
export function StartBuilder() {
  Start()
}
@Component
struct Start{
  @State Countdown: number = 5
  private timer: number = -1

  pathStack : NavPathStack = new NavPathStack()

  aboutToAppear() {
    this.startCountdown()
  }

  aboutToDisappear() {
    if (this.timer !== -1) {
      clearInterval(this.timer)
    }
  }

  startCountdown() {
    let remainingTime = this.Countdown

    const countdownTimer = setInterval(() => {
      remainingTime--
      if (remainingTime > 0) {
        this.Countdown = remainingTime
      } else {
        clearInterval(countdownTimer)
        this.pathStack.replacePathByName("Layout", null, false)
      }
    }, 1000)
  }

  build() {
    NavDestination(){
      Stack({ alignContent: Alignment.TopEnd}){
        Image($r("app.media.start"))
          .width("100%").height("100%")
          .expandSafeArea([SafeAreaType.SYSTEM],[SafeAreaEdge.TOP,SafeAreaEdge.BOTTOM])
        Button(`跳过 ${this.Countdown}s`)
          .margin(20)
          .padding({
            left: 14,
            right: 14,
            top: 7,
            bottom: 7
          })
          .backgroundColor('#4DFFFFFF')
          .fontColor('#FFFFFFFF')
          .borderRadius(20)
          .border({ width: 1, color: '#33FFFFFF' })
          .backdropBlur(15)
          .shadow({
            radius: 10,
            color: '#33000000',
            offsetX: 0,
            offsetY: 2
          })
          .onClick(() => {
            this.pathStack.replacePathByName("Layout",null,false)
          })
      }
    }
    // .title("广告业")
    .onReady((context : NavDestinationContext) => {
      this.pathStack = context.pathStack
    })
  }
}
