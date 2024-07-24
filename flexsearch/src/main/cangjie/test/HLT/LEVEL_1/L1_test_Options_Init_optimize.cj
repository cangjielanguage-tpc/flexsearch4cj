// 3rd_party_lib:flexSearch4cj/build/flexSearch4cj
// 3rd_party_lib_ohos:flexSearch4cj/build/aarch64-linux-ohos/flexSearch4cj
// dependence: ../flexSearch_common_Values.cj

@Test
public class TestIndex{
    @TestCase
    func L1_0_test_Options_Optimize_01(): Unit {
        var curOptions=Preset.DEFAULT.getIndexOptions()
        curOptions.optimize=true
        var index01 = Index(curOptions)
        index01.add("0", "shanxi")
        var re_exp=ArrayList<String>(["0"])
        var re=index01.search(querys:"shanxi")
        @Assert(re,re_exp)
    }
    @TestCase
    func L1_0_test_Options_Optimize_02(): Unit {
        var options_Document=Preset.DEFAULT.getDocumentOptions()
        options_Document.document=getDocumentOption()
        options_Document.optimize=true
        options_Document.encode=CharsetOptions.CjkDefault.encode
        var index02 = Document(options_Document)
        var data01=JsonObject(HashMap<String,JsonValue>([
                                                           ("url",JsonString("url1")),
                                                           ("tag",JsonString("房地产")),
                                                           ("title",JsonString("外卖小房地产哥7万元小城买房")),
                                                           ("content",JsonString("房地产一年前，李某在流浪吧详述了自己前往买房的经历，相比于一线城市的天价，5万一套房的叙说令一夜爆火。于是很多流浪的人也携带几万块现金，去往该地试图终结自己的流浪生涯"))
                                                        ]))
        index02.add(data01)
        var re= index02.search(query:"房地产")
        var re_exp=ArrayList<ArrayList<String>>(
                                                    ArrayList<String>(["{\"field\":\"title\",\"result\": [url1]}"]),
                                                    ArrayList<String>(["{\"field\":\"content\",\"result\": [url1]}"])
                                               )
        @Assert(re,re_exp)
    }
}