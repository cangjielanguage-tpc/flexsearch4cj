// 3rd_party_lib:flexSearch4cj/build/flexSearch4cj
// 3rd_party_lib_ohos:flexSearch4cj/build/aarch64-linux-ohos/flexSearch4cj
// dependence: ../flexSearch_common_Values.cj

@Test
public class TestIndex{
    var target="addIndex"
    @TestCase
    func L1_0_test_Options_Index_Tokenize_01(): Unit {
        var curOptions=Preset.DEFAULT.getIndexOptions()
        curOptions.tokenize="strict"
        var index01 = Index(curOptions)
        index01.add("0", target)
        var re_exp=ArrayList<String>(["0"])
        var indexSearchOptions=IndexSearchOptions()
        var re=index01.search(querys:target,options:indexSearchOptions)
        @Assert(re,re_exp)
    }
    @TestCase
    func L1_0_test_Options_Index_Tokenize_02(): Unit {
        var curOptions=Preset.DEFAULT.getIndexOptions()
        curOptions.tokenize="forward"
        var index01 = Index(curOptions)
        index01.add("0", target)
        var re_exp=ArrayList<String>(["0"])
        var indexSearchOptions=IndexSearchOptions()
        var re=index01.search(querys:target,options:indexSearchOptions)
        @Assert(re,re_exp)
    }
    @TestCase
    func L1_0_test_Options_Index_Tokenize_03(): Unit {
        var curOptions=Preset.DEFAULT.getIndexOptions()
        curOptions.tokenize="reverse"
        var index01 = Index(curOptions)
        index01.add("0", target)
        var re_exp=ArrayList<String>(["0"])
        var indexSearchOptions=IndexSearchOptions()
        var re=index01.search(querys:target,options:indexSearchOptions)
        @Assert(re,re_exp)
    }
    @TestCase
    func L1_0_test_Options_Index_Tokenize_04(): Unit {
        var curOptions=Preset.DEFAULT.getIndexOptions()
        curOptions.tokenize="full"
        var index01 = Index(curOptions)
        index01.add("0", target)
        var re_exp=ArrayList<String>(["0"])
        var indexSearchOptions=IndexSearchOptions()
        var re=index01.search(querys:target,options:indexSearchOptions)
        @Assert(re,re_exp)
    }
}