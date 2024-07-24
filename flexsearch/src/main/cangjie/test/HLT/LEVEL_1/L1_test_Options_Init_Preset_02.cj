// 3rd_party_lib:flexSearch4cj/build/flexSearch4cj
// 3rd_party_lib_ohos:flexSearch4cj/build/aarch64-linux-ohos/flexSearch4cj
// dependence: ../flexSearch_common_Values.cj

@Test
public class TestIndex{
    var re_exp=ArrayList<ArrayList<String>>([ArrayList<String>(["{\"field\":\"title\",\"result\": [url1, url2]}"]),
                                             ArrayList<String>(["{\"field\":\"content\",\"result\": [url1, url2]}"])])
    @TestCase
    func L1_0_test_Options_Preset_Document_01(): Unit {
        var options_Document=Preset.DEFAULT.getDocumentOptions()
        options_Document.document=getDocumentOption()
        options_Document.encode=CharsetOptions.CjkDefault.encode
        var index02 = Document(options_Document)
        var docData=getDocDataCur()
        for (i in docData){
            index02.add(i)
        }
        var re= index02.search(query:"房地产")
        @Assert(re,re_exp)
    }
    @TestCase
    func L1_0_test_Options_Preset_Document_02(): Unit {
        var options_Document=Preset.MEMORY.getDocumentOptions()
        options_Document.document=getDocumentOption()
        options_Document.encode=CharsetOptions.CjkDefault.encode
        var index02 = Document(options_Document)
        var docData=getDocDataCur()
        for (i in docData){
            index02.add(i)
        }
        var re= index02.search(query:"房地产")
        @Assert(re,ArrayList<ArrayList<String>>())
    }
    @TestCase
    func L1_0_test_Options_Preset_Document_03(): Unit {
        var options_Document=Preset.PERFORMANCE.getDocumentOptions()
        options_Document.document=getDocumentOption()
        options_Document.encode=CharsetOptions.CjkDefault.encode
        var index02 = Document(options_Document)
        var docData=getDocDataCur()
        for (i in docData){
            index02.add(i)
        }
        var re= index02.search(query:"房地产")
        @Assert(re,ArrayList<ArrayList<String>>())
    }
    @TestCase
    func L1_0_test_Options_Preset_Document_04(): Unit {
        var options_Document=Preset.MATCH.getDocumentOptions()
        options_Document.document=getDocumentOption()
        options_Document.encode=CharsetOptions.CjkDefault.encode
        var index02 = Document(options_Document)
        var docData=getDocDataCur()
        for (i in docData){
            index02.add(i)
        }
        var re= index02.search(query:"房地产")
        @Assert(re,re_exp)
    }
    @TestCase
    func L1_0_test_Options_Preset_Document_05(): Unit {
        var options_Document=Preset.SCORE.getDocumentOptions()
        options_Document.document=getDocumentOption()
        options_Document.encode=CharsetOptions.CjkDefault.encode
        var index02 = Document(options_Document)
        var docData=getDocDataCur()
        for (i in docData){
            index02.add(i)
        }
        var re= index02.search(query:"房地产")
        var re_exp=ArrayList<ArrayList<String>>()
        @Assert(re,re_exp)
    }
}
