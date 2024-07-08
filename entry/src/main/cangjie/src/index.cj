/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
from ohos import component.Row
from ohos import component.Button
from ohos import component.Text
from ohos import component.Flex
from ohos import component.CustomView
from ohos import component.FlexParams
from ohos import component.FlexDirection
from ohos import component.ItemAlign
from ohos import component.FlexAlign
from ohos import component.FontWeight
from ohos import component.TextOverflow
from ohos import component.BorderStyle
from ohos import component.loadNativeView
from ohos import component.CJEntry
from ohos import base.LengthProp
from ohos import base.Color
from ohos import state_macro_manage.Entry
from ohos import state_macro_manage.Component
from ohos import state_macro_manage.State
from ohos import state_manage.ObservedProperty
from ohos import state_manage.SubscriberManager

@Entry
@Component
class IndexPage {
    @State var rst: String = "Index page"
    var tfi: TestFuncIndex1 = TestFuncIndex1()
    var testIndex: Index = tfi.getNoneIndex()
    @State var hint_init: String = "请完成初始化"

    func render() {
        Flex(FlexParams(direction: FlexDirection.FlexColumn, alignItems: ItemAlign.Center, justifyContent: FlexAlign.Start)) {
            Text("文档数据：")
                .alignSelf(ItemAlign.Start)
                .fontSize(12)
                .fontWeight(FontWeight.Bold)
            Text(indexData1.toString())
                .width(100.percent)
                .height(26.percent)
                .margin(2)
                .borderWidth(1)
                .borderColor(0x28c989)
                .borderRadius(4)
                .fontSize(12)
                .fontWeight(FontWeight.Normal)
                .backgroundColor(0xf3f1f1)
                .maxLines(10)
                .textOverflow(TextOverflow.Ellipsis )
            Text(hint_init).fontSize(20).align(Alignment.Start).padding(10)
            Row() {
                Button("初始化")
                  .size(width: 100, height: 40 )
                  .margin( top: 10, right: 6, bottom: 0, left: 6 )
                  .fontColor(Color.WHITE)
                  .fontSize(12)
                  .fontWeight(FontWeight.Bold)
                  .backgroundColor(0x00a6ff)
                  .border(width: 1.px, color: Color(0x28c989), style: BorderStyle.Solid )
                  .borderRadius(2)
                  .onClick({ =>
                    spawn {
                         hint_init="正在进行初始化，请稍后...."
                         testIndex=tfi.IndexInit()
                         hint_init="初始化完成"
                        }
                  })
            }
            Row() {
                Button("add(26, 'z zz zzz')")
                  .size(width: 100, height: 40 )
                  .margin( top: 10, right: 6, bottom: 0, left: 6 )
                  .fontColor(Color.WHITE)
                  .fontSize(12)
                  .fontWeight(FontWeight.Bold)
                  .backgroundColor(0x00a6ff)
                  .border(width: 1.px, color: Color(0x28c989), style: BorderStyle.Solid )
                  .borderRadius(2)
                  .onClick({ =>
                    spawn {
                        this.rst=tfi.addIndex(testIndex)
                    }
                  })
                Button("remove(0)")
                  .size(width: 100, height: 40 )
                  .margin( top: 10, right: 6, bottom: 0, left: 6 )
                  .fontColor(Color.WHITE)
                  .fontSize(12)
                  .fontWeight(FontWeight.Bold)
                  .backgroundColor(0x00a6ff)
                  .border(width: 1.px, color: Color(0x28c989), style: BorderStyle.Solid )
                  .borderRadius(2)
                  .onClick({ =>
                    spawn {
                        this.rst=tfi.removeIndex(testIndex)
                    }
                  })
                Button("update(1, 'nb nbb nbbb')")
                  .size(width: 100, height: 40 )
                  .margin( top: 10, right: 6, bottom: 0, left: 6 )
                  .fontColor(Color.WHITE)
                  .fontSize(12)
                  .fontWeight(FontWeight.Bold)
                  .backgroundColor(0x00a6ff)
                  .border(width: 1.px, color: Color(0x28c989), style: BorderStyle.Solid )
                  .borderRadius(2)
                  .onClick({ =>
                    spawn {
                        this.rst=tfi.updateIndex(testIndex)
                    }
                  })
            }
            Row() {
                Button("search('c')")
                  .size(width: 100, height: 40 )
                  .margin( top: 10, right: 6, bottom: 0, left: 6 )
                  .fontColor(Color.WHITE)
                  .fontSize(12)
                  .fontWeight(FontWeight.Bold)
                  .backgroundColor(0x00a6ff)
                  .border(width: 1.px, color: Color(0x28c989), style: BorderStyle.Solid )
                  .borderRadius(2)
                  .onClick({ =>
                    spawn {
                        this.rst=tfi.searchIndex(testIndex)
                    }
                  })
                Button("append(26,' append ')")
                  .size(width: 100, height: 40 )
                  .margin( top: 10, right: 6, bottom: 0, left: 6 )
                  .fontColor(Color.WHITE)
                  .fontSize(12)
                  .fontWeight(FontWeight.Bold)
                  .backgroundColor(0x00a6ff)
                  .border(width: 1.px, color: Color(0x28c989), style: BorderStyle.Solid )
                  .borderRadius(2)
                  .onClick({ =>
                    spawn {
                        this.rst=tfi.appendIndex(testIndex)
                    }
                  })
                Button("export()")
                  .size(width: 100, height: 40 )
                  .margin( top: 10, right: 6, bottom: 0, left: 6 )
                  .fontColor(Color.WHITE)
                  .fontSize(12)
                  .fontWeight(FontWeight.Bold)
                  .backgroundColor(0x00a6ff)
                  .border(width: 1.px, color: Color(0x28c989), style: BorderStyle.Solid )
                  .borderRadius(2)
                  .onClick({ =>
                    spawn {
                        this.rst=tfi.exportIndex(testIndex)
                    }
                  })
            }
            Row() {
                Button("import(),需先先执行export()")
                  .size(width: 100, height: 40 )
                  .margin( top: 10, right: 6, bottom: 0, left: 6 )
                  .fontColor(Color.WHITE)
                  .fontSize(12)
                  .fontWeight(FontWeight.Bold)
                  .backgroundColor(0x00a6ff)
                  .border(width: 1.px, color: Color(0x28c989), style: BorderStyle.Solid )
                  .borderRadius(2)
                  .onClick({ =>
                    spawn {
                        this.rst=tfi.importIndex(testIndex)
                    }
                  })
            }
            Text("执行结果：")
                .alignSelf(ItemAlign.Start)
                .fontSize(12)
                .fontWeight(FontWeight.Bold)
            Text(this.rst)
                .width(100.percent)
                .height(30.percent)
                .margin(2)
                .borderWidth(1)
                .borderColor(0x28c989)
                .borderRadius(4)
                .fontSize(12)
                .fontWeight(FontWeight.Normal)
                .backgroundColor(0xf3f1f1)
                .maxLines(10)
                .textOverflow( TextOverflow.Ellipsis )
        }
        .width(100.percent)
        .height(100.percent)

    }
}
