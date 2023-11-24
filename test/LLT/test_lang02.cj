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
        let data: ArrayList<String> = ArrayList<String>(10)
        data.append("asdsad")
        let src = Index.init_filter(data)
        @Assert(src.size(), 1)
    }

    @TestCase
    public func LangTest2(): Unit {
        let data: ArrayList<String> = ArrayList<String>(1)
        let src = Index.init_filter(data)
        @Assert(src.size(), 0)
    }

    @TestCase
    public func LangTest3(): Unit {
        let data: ArrayList<String> = ArrayList<String>(15)
        let src = Index.init_filter(data)
        @Assert(src.size(), 0)
    }

    @TestCase
    public func LangTest4(): Unit {
        let data: ArrayList<String> = ArrayList<String>(100)
        let src = Index.init_filter(data)
        @Assert(src.size(), 0)
    }
}
