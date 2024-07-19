// 3rd_party_lib:flexSearch4cj/build/flexSearch4cj
// 3rd_party_lib_ohos:flexSearch4cj/build/aarch64-linux-ohos/flexSearch4cj
// dependence: ../flexSearch_common_Values.cj
var data=HashMap<String, Any>()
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
    func L0_test_Index_Basic_01(): Unit {
        index01.add("26", "z zz zzz")
        @Assert(index01.contain("26"),true)
        var re_exp=ArrayList<String>(["26"])
        @Assert(index01.search(querys:"z zz zzz"),re_exp)
    }
    @TestCase
    func L0_test_Index_Basic_02(): Unit {
        @Assert(index01.contain("0"),true)
        index01.remove("0")
        @Assert(index01.contain("0"),false)
    }
    @TestCase
    func L0_test_Index_Basic_03(): Unit {
        @Assert(index01.contain("1"),true)
        @Assert(index01.search(querys:"updateIndex"),ArrayList<String>())
        @Assert(index01.search(querys:"a aa"),ArrayList<String>(["1"]))
        index01.update("1", "updateIndex")
        @Assert(index01.search(querys:"updateIndex"),ArrayList<String>(["1"]))
        @Assert(index01.search(querys:"a aa"),ArrayList<String>())
    }
    @TestCase
    func L0_test_Index_Basic_import_export_04(): Unit {
        let index01 = Index(curOptions)
        let indexNew=Index(curOptions)
        index01.add("add01","content01")
        index01.exportIndex(callbackExportIndex)
        indexNew.importIndex("reg", data)
        indexNew.importIndex("cfg", data)
        indexNew.importIndex("map", data)
        indexNew.importIndex("ctx", data)
        indexNew.importIndex("oos", data)
        var re=indexNew.search(querys:"content01")
        @Assert(re,ArrayList<String>(["add01"]))
    }
}
public func callbackExportIndex(id: String, pojo: HashMap<String, Any>) :Unit{
    data.put(id,pojo[id])
}