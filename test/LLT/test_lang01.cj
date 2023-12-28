//// EXEC: cjc %import-path %L %l %f
//// EXEC: ./main

from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import unittest.testmacro.*
main() {
    let test = LangTest()
    test.LangTest1()
    test.LangTest2()
    return 0
}

@Test
public class LangTest {

    @TestCase
    public func LangTest1(): Unit {
        let src = normalize("sdfewqt------")
        let src2 = normalize("你好，中国")
        @Assert(src, "sdfewqt------")
    }

    @TestCase
    public func LangTest2(): Unit {
        let src = normalize("--*//++++++++")
        let src2 = normalize("@#￥￥#%&…………&（）")
        @Assert(src, "--*//++++++++")
    }
}
