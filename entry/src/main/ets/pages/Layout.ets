interface TabClass {
  title : string
  icon : Resource
}
@Builder
export function LayoutBuilder() {
  Layout()
}
@Component
struct Layout{

  pathStack : NavPathStack = new NavPathStack()
  tabData : TabClass[] = [
    {title : "推荐", icon : $r("app.media.ic_recommendation")},
    {title : "发现", icon : $r("app.media.ic_discover")},
    {title : "动态", icon : $r("app.media.ic_dynamic")},
    {title : "我的", icon : $r("app.media.ic_profile")},
  ]

  @Builder
  tabBuild (item: TabClass) {
    Column({space : 5 }){
        Image(item.icon)
          .width(30)
      Text(item.title)
        .fontSize(14)
        .fontColor("#7DF9FF")
        .fontWeight(FontWeight.Medium)
        .fontStyle(FontStyle.Normal)
    }
  }

  build() {
    NavDestination(){
      Tabs( {barPosition : BarPosition.End}) {
      ForEach(this.tabData ,(item : TabClass , index : number) => {
        TabContent(){
          Text("TabContent")
        }
        .tabBar(this.tabBuild( item))
      })
      }

    }
    .backgroundImage($r("app.media.bg"))
    .backgroundImageSize({ width: '100%', height: '100%' })
    // .title("布局页")/
    .onReady((context :  NavDestinationContext) => {
      this.pathStack = context.pathStack
    })
  }
}
