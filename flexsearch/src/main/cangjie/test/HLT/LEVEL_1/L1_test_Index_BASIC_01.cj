// 3rd_party_lib:flexSearch4cj/build/flexSearch4cj
// 3rd_party_lib_ohos:flexSearch4cj/build/aarch64-linux-ohos/flexSearch4cj
// dependence: ../flexSearch_common_Values.cj

@Test
public class TestIndex{
    var curOptions=getIndexOptionDefault()
    var index01 = Index(curOptions);
    public override func beforeEach(): Unit {
        index01 = Index(curOptions);
        for (i in 0..indexData.size) {
          index01.add("${i}", indexData[i])
        }
    }
    @TestCase
    func L1_0_test_Index_Basic_01(): Unit {
        index01.add("26", "z zz zzz")
        @Assert(index01.contain("26"),true)
        var re_exp=ArrayList<String>(["26"])
        @Assert(index01.search(querys:"z zz zzz"),re_exp)
    }
    @TestCase
    func L1_0_test_Index_Basic_02(): Unit {
        @Assert(index01.contain("0"),true)
        index01.remove("0")
        @Assert(index01.contain("0"),false)
    }
    @TestCase
    func L1_0_test_Index_Basic_03(): Unit {
        @Assert(index01.contain("1"),true)
        @Assert(index01.search(querys:"updateIndex"),ArrayList<String>())
        @Assert(index01.search(querys:"a aa"),ArrayList<String>(["1"]))
        index01.update("1", "updateIndex")
        @Assert(index01.search(querys:"updateIndex"),ArrayList<String>(["1"]))
        @Assert(index01.search(querys:"a aa"),ArrayList<String>())
    }
    @TestCase
    func L1_0_test_Index_Basic_05(): Unit {
        @Assert(index01.search(querys:"appendIndex"),ArrayList<String>())
        index01.append("${indexData.size+1}","appendIndex")
        @Assert(index01.search(querys:"appendIndex"),ArrayList<String>(["${indexData.size+1}"]))
    }
    @TestCase
    func L1_0_test_Index_Basic_06(): Unit {
        @Assert(index01.search(querys:"addIndex"),ArrayList<String>())
        index01.add("${indexData.size+1}","addIndex")//查不到
        @Assert(index01.search(querys:"addIndex"),ArrayList<String>(["${indexData.size+1}"]))
        @Assert(index01.search(querys:"appendIndex"),ArrayList<String>())
        index01.append("${indexData.size+1}","appendIndex")
        @Assert(index01.search(querys:"addIndex"),ArrayList<String>(["${indexData.size+1}"]))
        @Assert(index01.search(querys:"appendIndex"),ArrayList<String>(["${indexData.size+1}"]))
    }
}