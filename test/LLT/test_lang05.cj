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
        let data1: Array<String> = Array<String>(4, item: "----------9++++++")
        let data: HashMap<String, String> = HashMap<String, String>()
        data.put("a","ads69")
        let src = Index.filter(data1,data)
        @Assert(src.size, 4)
    }

    @TestCase
    public func LangTest2(): Unit {
        let data1: Array<String> = Array<String>(5, item: "你好，中国，仓颉")
        let data: HashMap<String, String> = HashMap<String, String>()
        data.put("你好，中国","ads69")
        data.put("你好，中国---++++","ads69++++")
        let src = Index.filter(data1,data)
        @Assert(src.size, 5)
    }

    @TestCase
    public func LangTest3(): Unit {
        let data1: Array<String> = Array<String>(10, item: "@￥#%…………………………")
        let data: HashMap<String, String> = HashMap<String, String>()
        data.put("你好，中国","ads69")
        data.put("你好，中国---++++","ads69++++")
        let src = Index.filter(data1,data)
        @Assert(src.size, 10)
    }
    

    @TestCase
    public func LangTest4(): Unit {
        let data1: Array<String> = Array<String>(10, item: "++655《》》？")
        let data: HashMap<String, String> = HashMap<String, String>()
        data.put("你好，中国","ads69")
        data.put("你好，中国---++++","ads69++++")
        data.put("--*//++++++++","ads69++++")
        let src = Index.filter(data1,data)
        @Assert(src.size, 10)
    }
    
}
