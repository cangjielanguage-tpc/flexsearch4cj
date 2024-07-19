// 3rd_party_lib:flexSearch4cj/build/flexSearch4cj
// 3rd_party_lib_ohos:flexSearch4cj/build/aarch64-linux-ohos/flexSearch4cj
// dependence: ../flexSearch_common_Values.cj

@Test
public class TestIndex{
    @TestCase
    func L1_0_test_Options_contextDepth_01(): Unit {
        var options_Document=Preset.DEFAULT.getDocumentOptions()
        options_Document.document=getDocumentOptionCur()
        options_Document.contextDepth=2
        options_Document.encode=CharsetOptions.CjkDefault.encode

        var index02 = Document(options_Document)
        var title_content=HashMap<String,JsonValue>([("title01",JsonString("房地产")),("title02",JsonString("content02")),("title03",JsonString("content03"))])
        var data01=JsonObject(HashMap<String,JsonValue>([("url",JsonString("url1")),
                                                       ("tag",JsonString("房地产")),
                                                       ("title",JsonObject(title_content)),
                                                       ("content",JsonString("房地产一年前，李某在流浪吧详述了自己前往买房的经历，相比于一线城市的天价，5万一套房的叙说令一夜爆火。于是很多流浪的人也携带几万块现金，去往该地试图终结自己的流浪生涯"))
                                                      ]))
        index02.add(data01)
        var searchOption=SearchOptions()
        searchOption.index=ArrayList<String>(["title01","title02"])
        var re= index02.search(query:"content02",options:searchOption)
        var re_exp=ArrayList<ArrayList<String>>()
        @Assert(re,re_exp)
    }
    @TestCase
    func L1_1_test_Options_contextDepth_02(): Unit {
        var options_Document=Preset.DEFAULT.getDocumentOptions()
        options_Document.document=getDocumentOptionCur()
        options_Document.contextDepth=Int64.Min
        options_Document.encode=CharsetOptions.CjkDefault.encode

        var index02 = Document(options_Document)
        var title_content=HashMap<String,JsonValue>([("title01",JsonString("房地产")),("title02",JsonString("content02")),("title03",JsonString("content03"))])
        var data01=JsonObject(HashMap<String,JsonValue>([("url",JsonString("url1")),
                                                       ("tag",JsonString("房地产")),
                                                       ("title",JsonObject(title_content)),
                                                       ("content",JsonString("房地产一年前，李某在流浪吧详述了自己前往买房的经历，相比于一线城市的天价，5万一套房的叙说令一夜爆火。于是很多流浪的人也携带几万块现金，去往该地试图终结自己的流浪生涯"))
                                                      ]))
        index02.add(data01)
        var searchOption=SearchOptions()
        searchOption.index=ArrayList<String>(["title01","title02"])
        var re= index02.search(query:"content02",options:searchOption)
        var re_exp=ArrayList<ArrayList<String>>()
        @Assert(re,re_exp)
    }
    @TestCase
    func L1_1_test_Options_contextDepth_03(): Unit {
        var options_Document=Preset.DEFAULT.getDocumentOptions()
        options_Document.document=getDocumentOptionCur()
        options_Document.contextDepth=Int64.Max
        options_Document.encode=CharsetOptions.CjkDefault.encode

        var index02 = Document(options_Document)
        var title_content=HashMap<String,JsonValue>([("title01",JsonString("房地产")),("title02",JsonString("content02")),("title03",JsonString("content03"))])
        var data01=JsonObject(HashMap<String,JsonValue>([("url",JsonString("url1")),
                                                       ("tag",JsonString("房地产")),
                                                       ("title",JsonObject(title_content)),
                                                       ("content",JsonString("房地产一年前，李某在流浪吧详述了自己前往买房的经历，相比于一线城市的天价，5万一套房的叙说令一夜爆火。于是很多流浪的人也携带几万块现金，去往该地试图终结自己的流浪生涯"))
                                                      ]))
        index02.add(data01)
        var searchOption=SearchOptions()
        searchOption.index=ArrayList<String>(["title01","title02"])
        var re= index02.search(query:"content02",options:searchOption)
        var re_exp=ArrayList<ArrayList<String>>()
        @Assert(re,re_exp)
    }
}
public func getDocumentOptionCur():DocumentOptions{
    var option_Document=DocumentOptions()
    option_Document.id="url"
    option_Document.tag="tag"
    option_Document.index=Array<String>(["title", "content","title01", "title02"])
    option_Document.store=Array<String>(["url", "title"])
    return option_Document
}