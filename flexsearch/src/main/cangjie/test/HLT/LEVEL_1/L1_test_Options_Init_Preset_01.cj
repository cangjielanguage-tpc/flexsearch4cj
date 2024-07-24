// 3rd_party_lib:flexSearch4cj/build/flexSearch4cj
// 3rd_party_lib_ohos:flexSearch4cj/build/aarch64-linux-ohos/flexSearch4cj
// dependence: ../flexSearch_common_Values.cj

@Test
public class TestIndex{
    var target="addIndex"
    @TestCase
    func L1_0_test_Options_Preset_Index_01(): Unit {
        var curOptions=Preset.DEFAULT.getIndexOptions()
        var index01 = Index(curOptions)
        index01.add("0", target)
        var re_exp=ArrayList<String>(["0"])
        var re=index01.search(querys:target)
        @Assert(re,re_exp)
    }
    @TestCase
    func L1_0_test_Options_Preset_Index_02(): Unit {
        var curOptions=Preset.MEMORY.getIndexOptions()
        var index01 = Index(curOptions)
        index01.add("0", target)
        var re_exp=ArrayList<String>(["0"])
        var re=index01.search(querys:target)
        @Assert(re,re_exp)
    }
    @TestCase
    func L1_0_test_Options_Preset_Index_03(): Unit {
        var curOptions=Preset.PERFORMANCE.getIndexOptions()
        var index01 = Index(curOptions)
        index01.add("0",target)
        var re_exp=ArrayList<String>(["0"])
        var re=index01.search(querys:target)
        @Assert(re,re_exp)
    }
    @TestCase
    func L1_0_test_Options_Preset_Index_04(): Unit {
        var curOptions=Preset.MATCH.getIndexOptions()
        var index01 = Index(curOptions)
        index01.add("0",target)
        var re_exp=ArrayList<String>(["0"])
        var re=index01.search(querys:target)
        @Assert(re,re_exp)
    }
    @TestCase
    func L1_0_test_Options_Preset_Index_05(): Unit {
        var curOptions=Preset.SCORE.getIndexOptions()
        var index01 = Index(curOptions)
        index01.add("0",target)
        var re_exp=ArrayList<String>(["0"])
        var re=index01.search(querys:target)
        @Assert(re,re_exp)
    }
}