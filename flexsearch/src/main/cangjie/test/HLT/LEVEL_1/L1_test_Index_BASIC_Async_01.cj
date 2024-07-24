// 3rd_party_lib:flexSearch4cj/build/flexSearch4cj
// 3rd_party_lib_ohos:flexSearch4cj/build/aarch64-linux-ohos/flexSearch4cj
// dependence: ../flexSearch_common_Values.cj

@Test
public class TestIndex{
    var curOptions=getIndexOptionDefault()
    var index01 = Index(curOptions);
    public override func beforeEach(): Unit {
        index01 = Index(curOptions);
    }
    /*有回调*/
    @TestCase
    func L1_0_test_Index_Basic_addAsync_01(): Unit {
        var fut=index01.addAsync("26", "z zz zzz",callback:callbackAddfunc)
        fut.get()
        @Assert(index01.contain("26"),true)
        @Assert(index01.contain("1"),true)
    }
    @TestCase
    func L1_0_test_Index_Basic_removeAsync_02(): Unit {
        index01.add("26", "z zz zzz")
        @Assert(index01.contain("26"),true)
        @Assert(index01.contain("1"),false)
        var fut=index01.removeAsync("26",callback:callbackAddfunc)
        fut.get()
        @Assert(index01.contain("26"),false)
        @Assert(index01.contain("1"),true)
    }
    @TestCase
    func L1_0_test_Index_Basic_updateAsync_03(): Unit {
        index01.add("26", "z zz zzz")
        @Assert(index01.contain("26"),true)
        var fut=index01.updateAsync("26", "updateIndex",callback:callbackAddfunc)
        fut.get()
        @Assert(index01.search(querys:"updateIndex"),ArrayList<String>(["26"]))
        @Assert(index01.search(querys:"z zz zzz"),ArrayList<String>())
    }
    @TestCase
    func L1_0_test_Index_Basic_appendAsync_04(): Unit {
        index01.add("26", "z zz zzz")
        @Assert(index01.search(querys:"appendIndex"),ArrayList<String>())
        var fut=index01.appendAsync("27","appendIndex",callback:callbackAddfunc)
        fut.get()
        @Assert(index01.search(querys:"appendIndex"),ArrayList<String>(["27"]))
    }
    @TestCase
    func L1_0_test_Index_Basic_appendAsync_05(): Unit {
        index01.add("26", "z zz zzz")
        @Assert(index01.search(querys:"appendIndex"),ArrayList<String>())
        var fut=index01.appendAsync("26","appendIndex",callback:callbackAddfunc)
        fut.get()
        @Assert(index01.search(querys:"appendIndex"),ArrayList<String>(["26"]))
    }
    @TestCase
    func L1_0_test_Index_Basic_searchAsync_06(): Unit {
        index01.add("26", "z zz zzz")
        @Assert(index01.search(querys:"appendIndex"),ArrayList<String>())
        @Assert(index01.search(querys:"z zz zzz"),ArrayList<String>(["26"]))
        var fut=index01.searchAsync(callback:callbackSearchfunc,querys:"appendIndex")
        var re=fut.get()
        @Assert(ArrayList<String>(),re)
        fut=index01.searchAsync(querys:"z zz zzz",callback:callbackSearchfunc)
        re=fut.get()
        @Assert(ArrayList<String>(["26end"]),re)
    }
}
public func callbackAddfunc(index:Index):Unit{
    index.add("1","callback")
}
public func callbackSearchfunc(arr:ArrayList<String>):Unit{
    for (i in 0..arr.size){
        arr[i]+="end"
    }
}