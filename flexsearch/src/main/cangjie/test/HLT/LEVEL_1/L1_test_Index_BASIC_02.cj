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
    }
    @TestCase
    func L1_0_test_Index_Basic_import_export_01(): Unit {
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