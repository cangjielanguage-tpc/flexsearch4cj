// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import collection.*
from std import unittest.testmacro.*
from std import regex.*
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
        let data = "addddddbddddddda"
        let src = Index.regex("b").matcher(data).split()
        @Assert(src.size, 2)
    }

    @TestCase
    public func LangTest2(): Unit {
        let data = "addddddaddddddda"
        let src = Index.regex("d").matcher(data).replace("-")
        @Assert(src, "a-dddddaddddddda")
    }
    
}
