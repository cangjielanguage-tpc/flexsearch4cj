// 3rd_party_lib:flexSearch4cj/build/flexSearch4cj
// 3rd_party_lib_ohos:flexSearch4cj/build/aarch64-linux-ohos/flexSearch4cj
// dependence: ../flexSearch_common_Values.cj

@Test
public class TestIndex{
    @TestCase
    func L1_0_test_Options_Encode_01(): Unit {
        var curOptions=Preset.DEFAULT.getIndexOptions()
        curOptions.encode=CharsetOptions.AraDefault.encode
        var index01 = Index(curOptions)
        var target="السلام عليكم"
        index01.add("1", target)
        var re= index01.search(querys:target)
        var re_exp=ArrayList<String>(["1"])
        @Assert(re,re_exp)
    }
    @TestCase
    func L1_0_test_Options_Encode_02(): Unit {
        var target="السلام عليكم"
        var options_Document=Preset.DEFAULT.getDocumentOptions()
        options_Document.document=getDocumentOption()
        options_Document.encode=CharsetOptions.AraDefault.encode
        var index02 = Document(options_Document)
        var docData=getCur()
        for (i in docData){
            index02.add(i)
        }
        var re= index02.search(query:target)
        var re_exp=ArrayList<ArrayList<String>>(ArrayList<String>(["{\"field\":\"content\",\"result\": [url1]}"]))
        @Assert(re,re_exp)
    }
}
public func getCur():Array<JsonObject>{
    var target="السلام عليكم"
    var data01=JsonObject(HashMap<String,JsonValue>([("url",JsonString("url1")),
                                                   ("tag",JsonString("房地产")),
                                                   ("title",JsonString("房地产")),
                                                   ("content",JsonString(target))
                                                  ]))
    var data02=JsonObject(HashMap<String,JsonValue>([("url",JsonString("url2")),
                                                   ("tag",JsonString("房地产")),
                                                   ("title",JsonString("房地产")),
                                                   ("content",JsonString("房地产"))
                                                  ]))
    return Array<JsonObject>([data01,data02])
}