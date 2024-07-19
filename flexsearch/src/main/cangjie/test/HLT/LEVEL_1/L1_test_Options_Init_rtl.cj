// 3rd_party_lib:flexSearch4cj/build/flexSearch4cj
// 3rd_party_lib_ohos:flexSearch4cj/build/aarch64-linux-ohos/flexSearch4cj
// dependence: ../flexSearch_common_Values.cj

@Test
public class TestIndex{

    @TestCase
    func L1_0_test_Options_rtl_01(): Unit {
        var curOptions=Preset.DEFAULT.getIndexOptions()
        curOptions.rtl=true
        var index01 = Index(curOptions)
        index01.add("1", "target")
        var re= index01.search(querys:"target")
        var re_exp=ArrayList<String>(["1"])
        @Assert(re,re_exp)
    }
    @TestCase
    func L1_0_test_Options_rtl_02(): Unit {
        var options_Document=Preset.DEFAULT.getDocumentOptions()
        options_Document.document=getDocumentOption()
        options_Document.encode=CharsetOptions.CjkDefault.encode
        options_Document.rtl=false
        var document01 = Document(options_Document)
        var data02=JsonObject(HashMap<String,JsonValue>([("url",JsonString("url2")),
                                                   ("tag",JsonString("房地产")),
                                                   ("title",JsonString("房地产")),
                                                   ("content",JsonString("房地产"))
                                                  ]))
        document01.add(data02,id:"1")
        var re= document01.search(query:"房地产")
        var re_exp=ArrayList<ArrayList<String>>([
                                                    ArrayList<String>(["{\"field\":\"title\",\"result\": [1]}"]),
                                                    ArrayList<String>(["{\"field\":\"content\",\"result\": [1]}"])
                                                ])
        @Assert(re,re_exp)
    }
}