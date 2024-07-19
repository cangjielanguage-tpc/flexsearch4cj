// 3rd_party_lib:flexSearch4cj/build/flexSearch4cj
// 3rd_party_lib_ohos:flexSearch4cj/build/aarch64-linux-ohos/flexSearch4cj
// dependence: ../flexSearch_common_Values.cj

from std import math.*

@Test
public class TestOptions{
    @TestCase
    func L1_0_test_Options_Limit_01(): Unit {
        var curOptions=Preset.DEFAULT.getIndexOptions()
        var index01 = Index(curOptions);
        var data_tmp=Array<String>([ "a", "a", "a"])
        for (i in 0..data_tmp.size) {
          index01.add("${i}", data_tmp[i])
        }
        var indexSearchOptions=IndexSearchOptions()
        indexSearchOptions.limit=2
        var re=index01.search(querys:"a",options:indexSearchOptions)
        var re_exp=ArrayList<String>(["0","1"])
        @Assert(re,re_exp)
        indexSearchOptions.limit=1
        re=index01.search(querys:"a",options:indexSearchOptions)
        re_exp=ArrayList<String>(["0"])
        @Assert(re,re_exp)
    }
    @TestCase
    func L1_0_test_Options_Limit_02(): Unit {
        var options_Document=Preset.DEFAULT.getDocumentOptions()
        options_Document.document=getDocumentOption()
        options_Document.encode=CharsetOptions.CjkDefault.encode
        var document01 = Document(options_Document)
        var docData=getDocDataCur()
        for (i in docData){
            document01.add(i)
        }
        var searchOption=SearchOptions()
        searchOption.index=ArrayList<String>(["content"])
        var re= document01.search(query:"房地产",options:searchOption)
        var re_exp=ArrayList<ArrayList<String>>([ArrayList<String>(["{\"field\":\"content\",\"result\": [url1, url2]}"])])
        @Assert(re,re_exp)
        searchOption.limit=1
        re= document01.search(query:"房地产",options:searchOption)
        re_exp=ArrayList<ArrayList<String>>([ArrayList<String>(["{\"field\":\"content\",\"result\": [url1]}"])])
        @Assert(re,re_exp)
    }
    @TestCase
    func L1_1_test_Options_Limit_03(): Unit {
        var options_Document=Preset.DEFAULT.getDocumentOptions()
        options_Document.document=getDocumentOption()
        options_Document.encode=CharsetOptions.CjkDefault.encode
        var document01 = Document(options_Document)
        var docData=getDocDataCur()
        for (i in docData){
            document01.add(i)
        }
        var searchOption=SearchOptions()
        searchOption.index=ArrayList<String>(["content"])
        searchOption.limit=Int64.Max
        var re= document01.search(query:"房地产",options:searchOption)
        var re_exp=ArrayList<ArrayList<String>>([ArrayList<String>(["{\"field\":\"content\",\"result\": [url1, url2]}"])])
        @Assert(re,re_exp)
    }
    @TestCase
    func L1_1_test_Options_Limit_04(): Unit {
        var options_Document=Preset.DEFAULT.getDocumentOptions()
        options_Document.document=getDocumentOption()
        options_Document.encode=CharsetOptions.CjkDefault.encode
        var document01 = Document(options_Document)
        var docData=getDocDataCur()
        for (i in docData){
            document01.add(i)
        }
        var searchOption=SearchOptions()
        searchOption.index=ArrayList<String>(["content"])
        searchOption.limit=Int64.Min
        var re= document01.search(query:"房地产",options:searchOption)
        var re_exp=ArrayList<ArrayList<String>>([ArrayList<String>(["{\"field\":\"content\",\"result\": [url1, url2]}"])])
        @Assert(re,re_exp)
    }
}