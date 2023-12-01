// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import unittest.testmacro.*
from std import collection.*
from encoding import json.*

main() {
    let test = CommonTest()
    test.CommonTest1()
    test.CommonTest2()
    test.CommonTest3()
    test.CommonTest4()
    return 0
}
@Test
public class CommonTest {

    @TestCase
    public func CommonTest1(): Unit {
        let str1 = ArabicDefault.encode("qwerttsu - -")
        @Assert(str1.size, 1)
    }

    @TestCase
    public func CommonTest2(): Unit {
        let src = ArabicDefault.rtl
        ArabicDefault.ec
        ArabicDefault.regex
        ArabicDefault.split
        let str1 = ArabicDefault.encode("qwerttyu - -")
        @Assert(src, true)
        @Assert(str1.size, 1)
    }

    @TestCase
    public func CommonTest3(): Unit {
        let src = CjkDefault.rtl
        CjkDefault.tokenize
        CjkDefault.regex
        CjkDefault.ec
        let str1 = CjkDefault.encode("qwerttyu - -666")
        @Assert(src, false)
        @Assert(str1.size, 0)
    }

    @TestCase
    public func CommonTest4(): Unit {
        let src = LangCyrillic.rtl
        let src1 = LangCyrillic.tokenize
        let str1 = LangCyrillic.encode("qwerttyu - -666 9999 9")
        @Assert(src, false)
        @Assert(src1, "")
        @Assert(str1.size, 2)
    }

   
}
