/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package ohos_app_cangjie_entry
import ohos.component.Row
import ohos.component.Button
import ohos.component.Text
import ohos.component.Flex
import ohos.component.CustomView
import ohos.component.FlexParams
import ohos.component.FlexDirection
import ohos.component.ItemAlign
import ohos.component.FlexAlign
import ohos.component.FontWeight
import ohos.component.TextOverflow
import ohos.component.BorderStyle
import ohos.component.loadNativeView
import ohos.component.CJEntry
import ohos.base.LengthProp
import ohos.base.Color
import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.State
import ohos.state_macro_manage.r
import ohos.state_manage.ObservedProperty
import ohos.state_manage.SubscriberManager
import ohos.component.Alignment
import ohos.concurrency.*
import flexsearch.*
@Entry
@Component
class DocumentPage {
    @State var rst: String = "Document page"
    @State var hint_init: String = "请完成初始化"
    @State var pageNo: Int64  = 0
    var tfi: TestFuncDoc = TestFuncDoc()
    var testIndex: Document = tfi.getNoneDocument()
    func build() {
            Flex(FlexParams(direction: FlexDirection.Column, alignItems: ItemAlign.Center, justifyContent: FlexAlign.Start)) {
                Text("文档数据：")
                    .alignSelf(ItemAlign.Start)
                    .fontSize(12)
                    .fontWeight(FontWeight.Bold)
                Text(docs.toString())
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
                Row(10) {
                    Button("初始化")
                      .size(width: 160, height: 36 )
                      .margin( top: 10, right: 6, bottom: 0, left: 6 )
                      .fontColor(Color.WHITE)
                      .fontSize(12)
                      .fontWeight(FontWeight.Bold)
                      .backgroundColor(0x00a6ff)
                      .border(width: 1.px, color: Color(0x28c989), style: BorderStyle.Solid )
                      .borderRadius(2)
                      .onClick({ =>
                        hint_init="正在进行初始化，请稍后...."
                        spawn {
                            testIndex = tfi.DocumentInit()
                            launch({ =>
                                hint_init="初始化完成"
                            })
                        }
                      })

                }
                Row(10) {
                    Button("单字段(content)搜索-关键词“房地产”")
                      .size(width: 160, height: 36 )
                      .margin( top: 10, right: 6, bottom: 0, left: 6 )
                      .fontColor(Color.WHITE)
                      .fontSize(12)
                      .fontWeight(FontWeight.Bold)
                      .backgroundColor(0x00a6ff)
                      .border(width: 1.px, color: Color(0x28c989), style: BorderStyle.Solid )
                      .borderRadius(2)
                      .onClick({ =>
                        spawn {
                            let result = tfi.oneFieldSearchTest(testIndex).toString()
                            launch({ =>
                                this.rst = result
                            })
                        }
                      })
                    Button("多字段(title&content)搜索-关键词“房地产”")
                      .size(width: 160, height: 36 )
                      .margin( top: 10, right: 6, bottom: 0, left: 6 )
                      .fontColor(Color.WHITE)
                      .fontSize(12)
                      .fontWeight(FontWeight.Bold)
                      .backgroundColor(0x00a6ff)
                      .border(width: 1.px, color: Color(0x28c989), style: BorderStyle.Solid )
                      .borderRadius(2)
                      .onClick({ =>
                        spawn {
                            let result = tfi.multiFieldSearchTest(testIndex).toString()
                            launch({ =>
                                this.rst = result
                            })
                        }
                      })

                }
                Row(10) {
                    Button("通过tag(房产、疫情)搜索")
                      .size(width: 160, height: 36 )
                      .margin( top: 10, right: 6, bottom: 0, left: 6 )
                      .fontColor(Color.WHITE)
                      .fontSize(12)
                      .fontWeight(FontWeight.Bold)
                      .backgroundColor(0x00a6ff)
                      .border(width: 1.px, color: Color(0x28c989), style: BorderStyle.Solid )
                      .borderRadius(2)
                      .onClick({ =>
                        spawn {
                            let result = tfi.searchByTag(testIndex).toString()
                            launch({ =>
                                this.rst = result
                            })
                        }
                      })
                    Button("分页搜索-每次点击pageNo加1")
                      .size(width: 160, height: 36 )
                      .margin( top: 10, right: 6, bottom: 0, left: 6 )
                      .fontColor(Color.WHITE)
                      .fontSize(12)
                      .fontWeight(FontWeight.Bold)
                      .backgroundColor(0x00a6ff)
                      .border(width: 1.px, color: Color(0x28c989), style: BorderStyle.Solid )
                      .borderRadius(2)
                      .onClick({ =>
                        spawn {
                            let result = tfi.paginationQuery(testIndex, this.pageNo)
                            launch({ =>
                                this.rst = result
                                this.pageNo++
                            })
                        }
                      })

                }
                Row(10) {
                    Button("removeAsyncTest")
                      .size(width: 160, height: 36 )
                      .margin( top: 10, right: 6, bottom: 0, left: 6 )
                      .fontColor(Color.WHITE)
                      .fontSize(12)
                      .fontWeight(FontWeight.Bold)
                      .backgroundColor(0x00a6ff)
                      .border(width: 1.px, color: Color(0x28c989), style: BorderStyle.Solid )
                      .borderRadius(2)
                      .onClick({ =>
                        spawn {
                            tfi.removeTest(testIndex)
                            launch({ =>
                                this.rst="removeAsync method result, please look for log,hilog搜索：removeAsync result please check"
                            })
                        }
                      })
                    Button("updateAsyncTest")
                      .size(width: 160, height: 36 )
                      .margin( top: 10, right: 6, bottom: 0, left: 6 )
                      .fontColor(Color.WHITE)
                      .fontSize(12)
                      .fontWeight(FontWeight.Bold)
                      .backgroundColor(0x00a6ff)
                      .border(width: 1.px, color: Color(0x28c989), style: BorderStyle.Solid )
                      .borderRadius(2)
                      .onClick({ =>
                        spawn {
                            tfi.updateTest(testIndex)
                            launch({ =>
                                this.rst="updateAsync method result, please look for log,hilog搜索：updateAsync result please check"
                            })
                        }
                      })

                }
                Row(10) {
                    Button("storeGetTest")
                      .size(width: 160, height: 36 )
                      .margin( top: 10, right: 6, bottom: 0, left: 6 )
                      .fontColor(Color.WHITE)
                      .fontSize(12)
                      .fontWeight(FontWeight.Bold)
                      .backgroundColor(0x00a6ff)
                      .border(width: 1.px, color: Color(0x28c989), style: BorderStyle.Solid )
                      .borderRadius(2)
                      .onClick({ =>
                        spawn {
                            let result = tfi.storeGetTest().toString()
                            launch({ =>
                                this.rst = result
                            })
                        }
                      })
                    Button("storeSetTest")
                      .size(width: 160, height: 36 )
                      .margin( top: 10, right: 6, bottom: 0, left: 6 )
                      .fontColor(Color.WHITE)
                      .fontSize(12)
                      .fontWeight(FontWeight.Bold)
                      .backgroundColor(0x00a6ff)
                      .border(width: 1.px, color: Color(0x28c989), style: BorderStyle.Solid )
                      .borderRadius(2)
                      .onClick({ =>
                        spawn {
                            let result = tfi.storeSetTest(testIndex).toString()
                            launch({ =>
                                this.rst = result
                            })
                        }
                      })

                }
                Row(10) {
                    Button("appendTest")
                      .size(width: 160, height: 36 )
                      .margin( top: 10, right: 6, bottom: 0, left: 6 )
                      .fontColor(Color.WHITE)
                      .fontSize(12)
                      .fontWeight(FontWeight.Bold)
                      .backgroundColor(0x00a6ff)
                      .border(width: 1.px, color: Color(0x28c989), style: BorderStyle.Solid )
                      .borderRadius(2)
                      .onClick({ =>
                        spawn {
                            let result = tfi.appendTest(testIndex).toString()
                            launch({ =>
                                this.rst = result
                            })
                        }
                      })
                    Button("searchCacheTest")
                      .size(width: 160, height: 36 )
                      .margin( top: 10, right: 6, bottom: 0, left: 6 )
                      .fontColor(Color.WHITE)
                      .fontSize(12)
                      .fontWeight(FontWeight.Bold)
                      .backgroundColor(0x00a6ff)
                      .border(width: 1.px, color: Color(0x28c989), style: BorderStyle.Solid )
                      .borderRadius(2)
                      .onClick({ =>
                        spawn {
                            let result = tfi.searchCacheTest(testIndex).toString()
                            launch({ =>
                                this.rst = result
                            })
                        }
                      })

                }
                Row(10) {
                    Button("exportTest")
                      .size(width: 160, height: 36 )
                      .margin( top: 10, right: 6, bottom: 0, left: 6 )
                      .fontColor(Color.WHITE)
                      .fontSize(12)
                      .fontWeight(FontWeight.Bold)
                      .backgroundColor(0x00a6ff)
                      .border(width: 1.px, color: Color(0x28c989), style: BorderStyle.Solid )
                      .borderRadius(2)
                      .onClick({ =>
                        spawn {
                            tfi.exportTest(testIndex)
                            launch({ =>
                                this.rst= "export async method result, please look for log,hilog搜索：export log please check"
                            })
                        }
                      })
                    Button("importTest，需先执行exportTest")
                      .size(width: 160, height: 36 )
                      .margin( top: 10, right: 6, bottom: 0, left: 6 )
                      .fontColor(Color.WHITE)
                      .fontSize(12)
                      .fontWeight(FontWeight.Bold)
                      .backgroundColor(0x00a6ff)
                      .border(width: 1.px, color: Color(0x28c989), style: BorderStyle.Solid )
                      .borderRadius(2)
                      .onClick({ =>
                        spawn {
                            tfi.importTest(testIndex)
                            launch({ =>
                                this.rst= "import async method result, please look for log,hilog搜索：IMPORT log please check :"
                            })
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
        }
}