// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import collection.*
from std import unittest.testmacro.*
main() {
    let test = LangTest()
    test.LangTest1()
    test.LangTest2()
    test.LangTest3()
    test.LangTest4()
    return 0
}

@Test
public class LangTest {

    @TestCase
    public func LangTest1(): Unit {
        let data: Array<String> = Array<String>(10, item: "ads")
        let src = Index.init_filter(data)
        @Assert((src as HashMap<String, Int64>).getOrThrow().size, 1)
    }

    @TestCase
    public func LangTest2(): Unit {
        let data: Array<String> = Array<String>(1, item: "你好，中国")
        let src = Index.init_filter(data)
        @Assert((src as HashMap<String, Int64>).getOrThrow().size, 1)
    }

    @TestCase
    public func LangTest3(): Unit {
        let data: Array<String> = Array<String>(15, item: "@#￥￥#%&…………&（）")
        let src = Index.init_filter(data)
        @Assert((src as HashMap<String, Int64>).getOrThrow().size, 1)
    }

    @TestCase
    public func LangTest4(): Unit {
        let data: Array<String> = Array<String>(100, item: "--*//++++++++")
        let src = Index.init_filter(data)
        @Assert((src as HashMap<String, Int64>).getOrThrow().size, 1)
    }
}
