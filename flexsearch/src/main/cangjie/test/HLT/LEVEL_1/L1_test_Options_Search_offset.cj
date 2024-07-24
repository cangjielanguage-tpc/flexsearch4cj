// 3rd_party_lib:flexSearch4cj/build/flexSearch4cj
// 3rd_party_lib_ohos:flexSearch4cj/build/aarch64-linux-ohos/flexSearch4cj
// dependence: ../flexSearch_common_Values.cj

@Test
public class TestIndex{
    @TestCase
    func L1_0_test_Options_Offset_01(): Unit {
        var curOptions=Preset.DEFAULT.getIndexOptions()
        var index01 = Index(curOptions);
        var data_tmp=Array<String>([ "a", "a", "a"])
        for (i in 0..data_tmp.size) {
          index01.add("${i}", data_tmp[i])
        }
        var re_exp=ArrayList<String>(["0","1","2"])
        var indexSearchOptions=IndexSearchOptions()
        indexSearchOptions.offset=0
        var re=index01.search(querys:"a",options:indexSearchOptions)
        @Assert(re,re_exp)
        indexSearchOptions.offset=1
        re=index01.search(querys:"a",options:indexSearchOptions)
        re_exp=ArrayList<String>(["1","2"])
        @Assert(re,re_exp)
    }
    @TestCase
    func L1_1_test_Options_Offset_02(): Unit {
        var curOptions=Preset.DEFAULT.getIndexOptions()
        var index01 = Index(curOptions);
        var data_tmp=Array<String>([ "a", "a", "a"])
        for (i in 0..data_tmp.size) {
          index01.add("${i}", data_tmp[i])
        }
        var re_exp=ArrayList<String>(["0","1","2"])
        var indexSearchOptions=IndexSearchOptions()
        indexSearchOptions.offset=Int64.Max
        var re=index01.search(querys:"a",options:indexSearchOptions)
        re_exp=ArrayList<String>()
        @Assert(re,re_exp)
    }
    @TestCase
    func L1_1_test_Options_Offset_03(): Unit {
        var curOptions=Preset.DEFAULT.getIndexOptions()
        var index01 = Index(curOptions);
        var data_tmp=Array<String>([ "a", "a", "a"])
        for (i in 0..data_tmp.size) {
          index01.add("${i}", data_tmp[i])
        }
        var re_exp=ArrayList<String>(["0","1","2"])
        var indexSearchOptions=IndexSearchOptions()
        indexSearchOptions.offset=Int64.Min
        var re=index01.search(querys:"a",options:indexSearchOptions)
        re_exp=ArrayList<String>(["0","1","2"])
        @Assert(re,re_exp)
    }
    @TestCase
    func L1_0_test_Options_Offset_04(): Unit {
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
        searchOption.offset=1
        re= document01.search(query:"房地产",options:searchOption)
        re_exp=ArrayList<ArrayList<String>>([ArrayList<String>(["{\"field\":\"content\",\"result\": [url2]}"])])
        @Assert(re,re_exp)
    }
}