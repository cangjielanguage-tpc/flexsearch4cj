// 3rd_party_lib:flexSearch4cj/build/flexSearch4cj
// 3rd_party_lib_ohos:flexSearch4cj/build/aarch64-linux-ohos/flexSearch4cj
// dependence: fixSearch_common_Values.cj

@Test
public class TestIndex{
    @TestCase
    func test_Options_Cache_01(): Unit {
        var curOptions=Preset.DEFAULT.getIndexOptions()
        curOptions.cache=CacheClass(100)
        curOptions.encode=CharsetOptions.CjkDefault.encode
        var index01 = Index(curOptions)
        index01.add("0", "abc")
        var re_exp=ArrayList<String>()
        var re=index01.search(querys:"abc")
        @Assert(re,re_exp)
    }
    @TestCase
    func test_Options_Cache_02(): Unit {
        var options_Document=Preset.DEFAULT.getDocumentOptions()
        options_Document.document=getDocumentOption()
        options_Document.encode=CharsetOptions.CjkDefault.encode
        var index02 = Document(options_Document)
        var docData=getDocDataCur()
        for (i in docData){
            index02.add(i)
        }
        var re= index02.search(query:"房地产")
        var re_exp=ArrayList<ArrayList<String>>([ArrayList<String>(["{\"field\":\"title\",\"result\": [url1, url2]}"]),
                                                 ArrayList<String>(["{\"field\":\"content\",\"result\": [url1, url2]}"])])
        @Assert(re,re_exp)
    }
}