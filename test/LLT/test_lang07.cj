// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import unittest.testmacro.*
from std import collection.*
from encoding import json.*

main() {
    let test = CommonTest()
    test.execute()
    test.printResult()
    // test.CommonTest1()
    // test.CommonTest2()
    // test.CommonTest3()
    // test.CommonTest4()
    return test.getTestInfo().errorCount + test.getTestInfo().failedCount
}
@Test
public class CommonTest {

    @TestCase
    public func CommonTest1(): Unit {
        let str1 = ArabicDefaults.encodes("qwerttsu - -")
        @Assert(str1.size, 2)
    }

    @TestCase
    public func CommonTest2(): Unit {
        let src = LangArabicDefault.rtl
        LangArabicDefault.ec
        LangArabicDefault.regex
        LangArabicDefault.split
        let str1 = ArabicDefaults.encodes("qwerttyu - -")
        @Assert(src, true)
        @Assert(str1.size, 2)
    }

    @TestCase
    public func CommonTest3(): Unit {
        let src = LangCjkDefault.rtl
        LangCjkDefault.tokenize
        LangCjkDefault.regex
        LangCjkDefault.ec
        let str1 = CjkDefaults.encodes("qwerttyu - -666")
        @Assert(src, false)
        @Assert(str1.size, 0)
    }

    @TestCase
    public func CommonTest4(): Unit {
        let src = LangCyrillicDefault.rtl
        let src1 = LangCyrillicDefault.tokenize
        let str1 = LangCyrillics.encodes("qwerttyu - -666 9999 9")
        @Assert(src, false)
        @Assert(src1, "")
        @Assert(str1.size, 2)
    }

   
}

public open class ArabicDefaults <: LangArabicDefault {

    protected static func encodes(str1: String): ArrayList<String> {
         return ArabicDefaults.encode(str1)
    }
}

public open class CjkDefaults <: LangCjkDefault {

    protected static func encodes(str1: String): ArrayList<String> {
         return CjkDefaults.encode(str1)
    }
}

public open class LangCyrillics <: LangCyrillicDefault {

    protected static func encodes(str1: String): ArrayList<String> {
         return LangCyrillics.encode(str1)
    }
}
