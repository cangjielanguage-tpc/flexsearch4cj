// 3rd_party_lib:flexSearch4cj/build/flexSearch4cj
// 3rd_party_lib_ohos:flexSearch4cj/build/aarch64-linux-ohos/flexSearch4cj
// dependence: ../flexSearch_common_Values.cj

@Test
public class TestIndex{
    @TestCase
    func L1_0_test_Options_Cache_01(): Unit {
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
    func L1_1_test_Options_Cache_02(): Unit {
        var curOptions=Preset.DEFAULT.getIndexOptions()
        curOptions.cache=CacheClass(Int64.Max)
        curOptions.encode=CharsetOptions.CjkDefault.encode
        var index01 = Index(curOptions)
        index01.add("0", "abc")
        var re_exp=ArrayList<String>()
        var re=index01.search(querys:"abc")
        @Assert(re,re_exp)
    }
    @TestCase
    func L1_1_test_Options_Cache_03(): Unit {
        var curOptions=Preset.DEFAULT.getIndexOptions()
        curOptions.cache=CacheClass(Int64.Min)
        curOptions.encode=CharsetOptions.CjkDefault.encode
        var index01 = Index(curOptions)
        index01.add("0", "abc")
        var re_exp=ArrayList<String>()
        var re=index01.search(querys:"abc")
        @Assert(re,re_exp)
    }
}