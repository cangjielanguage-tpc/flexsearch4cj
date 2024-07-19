// 3rd_party_lib:flexSearch4cj/build/flexSearch4cj
// 3rd_party_lib_ohos:flexSearch4cj/build/aarch64-linux-ohos/flexSearch4cj
// dependence: ../flexSearch_common_Values.cj

@Test
public class TestIndex{
    @TestCase
    func L1_0_test_Options_Resolution_01(): Unit {
        var options_Document=Preset.DEFAULT.getDocumentOptions()
        options_Document.document=getDocumentOption()
        options_Document.encode=CharsetOptions.CjkDefault.encode
        options_Document.resolution=5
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
    @TestCase
    func L1_1_test_Options_Resolution_02(): Unit {
        var options_Document=Preset.DEFAULT.getDocumentOptions()
        options_Document.document=getDocumentOption()
        options_Document.encode=CharsetOptions.CjkDefault.encode
        try{
            options_Document.resolution=Int64.Max
            var index02 = Document(options_Document)
            var docData=getDocDataCur()
            for (i in docData){
                index02.add(i)
            }
            var re= index02.search(query:"房地产")
            var re_exp=ArrayList<ArrayList<String>>([ArrayList<String>(["{\"field\":\"title\",\"result\": [url1, url2]}"]),
                                                     ArrayList<String>(["{\"field\":\"content\",\"result\": [url1, url2]}"])])
            @Assert(re,re_exp)
        }catch(e:OutOfMemoryError) {
        }
    }
    @TestCase
    func L1_1_test_Options_Resolution_03(): Unit {
        var options_Document=Preset.DEFAULT.getDocumentOptions()
        options_Document.document=getDocumentOption()
        options_Document.encode=CharsetOptions.CjkDefault.encode
        options_Document.resolution=Int64.Min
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