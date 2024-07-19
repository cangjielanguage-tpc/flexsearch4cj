/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
from ohos import router.Router
@Entry
@Component
class MyView {
    func render() {
        Flex( FlexParams(direction: FlexDirection.FlexColumn, alignItems: ItemAlign.Center, justifyContent: FlexAlign.Start )) {
          Button("demo for {@code Index}")
            .size( width: 300, height: 36)
            .margin( top: 20, right: 6, bottom: 0, left: 6 )
            .fontColor(Color.WHITE)
            .fontSize(14)
            .fontWeight(FontWeight.Bold)
            .backgroundColor(0x00a6ff)
            .borderWidth(1)
            .borderColor(0x28c989)
            .borderRadius(2)
            .borderStyle(BorderStyle.Solid)
            .onClick({ =>
              Router.push(url: "IndexPage")
            })
        Button("demo for {@code Document}")
            .size( width: 300, height: 36)
            .margin( top: 20, right: 6, bottom: 0, left: 6 )
            .fontColor(Color.WHITE)
            .fontSize(14)
            .fontWeight(FontWeight.Bold)
            .backgroundColor(0x00a6ff)
            .borderWidth(1)
            .borderColor(0x28c989)
            .borderRadius(2)
            .borderStyle(BorderStyle.Solid)
            .onClick({ =>
              Router.push(url: "DocumentPage")
            })

        Button("demo for Performance Page")
            .size( width: 300, height: 36)
            .margin( top: 20, right: 6, bottom: 0, left: 6 )
            .fontColor(Color.WHITE)
            .fontSize(14)
            .fontWeight(FontWeight.Bold)
            .backgroundColor(0x00a6ff)
            .borderWidth(1)
            .borderColor(0x28c989)
            .borderRadius(2)
            .borderStyle(BorderStyle.Solid)
            .onClick({ =>
              Router.push(url: "PerformancePage")
            })
        }
        .width(100.percent)
        .height(100.percent)
    }

}