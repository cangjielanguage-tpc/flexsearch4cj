// 3rd_party_lib:flexSearch4cj/build/flexSearch4cj
// 3rd_party_lib_ohos:flexSearch4cj/build/aarch64-linux-ohos/flexSearch4cj
// dependence: ../flexSearch_common_Values.cj

var data=HashMap<String, Any>()
@Test
public class TestDocument{
    /***
        基础用法
    ***/
    var options_Document=getDocumentOptionDefault()
    var documentIndex01 = Document(options_Document)
    var docData=getDocData()
    public override func beforeEach(): Unit {
        documentIndex01 = Document(options_Document)
        for (i in docData){
            documentIndex01.add(i)
        }
    }
    @TestCase
    func L1_0_test_Document_Basic_import_export_01(): Unit {
        var searchOption=SearchOptions()
        searchOption.index=ArrayList<String>(["content"])
        var re= documentIndex01.search(query:"房地产",options:searchOption)
        var re_exp=ArrayList<ArrayList<String>>([ArrayList<String>(["{\"field\":\"content\",\"result\": [url1, url2, url3, url4, url6, url7, url8, url9]}"])])
        @Assert(re,re_exp)

        var documentIndexNew=Document(options_Document)
        documentIndex01.exportDocument(CallbackExportIndex)
        documentIndexNew.importDocument("content.cfg", data)
        documentIndexNew.importDocument("content.map", data)
        documentIndexNew.importDocument("content.ctx", data)
        documentIndexNew.importDocument("content.oos", data)

        var re_new= documentIndexNew.search(query:"房地产",options:searchOption)
        var re_exp_new=ArrayList<ArrayList<String>>([ArrayList<String>(["{\"field\":\"content\",\"result\": [url1, url2, url3, url4, url6, url7, url8, url9]}"])])
        @Assert(re_new,re_exp_new)
    }
    @TestCase
    func L1_0_test_Document_Basic_import_export_02(): Unit {
        var searchOption=SearchOptions()
        searchOption.index=ArrayList<String>(["title"])
        var re= documentIndex01.search(query:"房地产",options:searchOption)
        var re_exp=ArrayList<ArrayList<String>>([ArrayList<String>(["{\"field\":\"title\",\"result\": [url1, url9, url10]}"])])
        @Assert(re,re_exp)

        var documentIndexNew=Document(options_Document)
        documentIndex01.exportDocument(CallbackExportIndex)
        documentIndexNew.importDocument("title.reg", data)
        documentIndexNew.importDocument("title.cfg", data)
        documentIndexNew.importDocument("title.map", data)
        documentIndexNew.importDocument("title.ctx", data)
        documentIndexNew.importDocument("title.oos", data)

        var re_new= documentIndexNew.search(query:"房地产",options:searchOption)
        var re_exp_new=ArrayList<ArrayList<String>>([ArrayList<String>(["{\"field\":\"title\",\"result\": [url1, url9, url10]}"])])
        @Assert(re_new,re_exp_new)
    }
}
public func CallbackExportIndex(id: String, pojo: HashMap<String, Any>):Unit {
    data.put(id,pojo[id])
}