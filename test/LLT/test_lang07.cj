// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import unittest.testmacro.*
from flexSearch4cj import lang.*
from flexSearch4cj import lang.arabic.*
from flexSearch4cj import lang.cjk.*
from flexSearch4cj import lang.cyrillic.*
main() {
    let test = CommonTest()
    test.CommonTest1()
    test.CommonTest2()
    test.CommonTest3()
    test.CommonTest4()
    return 0
}

public class IndexInterTest<: IndexInterface  {
    public func add(id: Any, content: String): Unit{}
    
    public func append(id: Any, content: String): Unit {}

    public func search(query: Any, limit: Any, options: Any): Array<Any> {
        return Array<Any>()
    }

    public func update(id: Any, content: String): Unit {}

    public func remove(id: Any): Unit {}

    public func export(callback: CallBack, self: Object, fieldKey: String, index_doc: Int64, index: Int64): Bool {
        return true
    }

    public func importIndex(key: String, data: Any): Unit {}
}

public class DocumentInterfaceTest<: DocumentInterface   {
    public init(){}

    public func export(callback: CallBack, self: Object, field: String, index_doc: Int64, index: Int64): Bool {
        return true
    }
}

@Test
public class CommonTest {

    @TestCase
    public func CommonTest1(): Unit {
        IndexInterTest()
        DocumentInterfaceTest()
        let src = Langat().filter
        @Assert(src.size, 129)
    }

    @TestCase
    public func CommonTest2(): Unit {
        let src = ArabicDefault.rtl
        ArabicDefault.ec
        ArabicDefault.regex
        ArabicDefault.split
        let str1 = ArabicDefault().encode("qwerttyu - -")
        @Assert(src, true)
        @Assert(str1.size, 3)
    }

    @TestCase
    public func CommonTest3(): Unit {
        let src = CjkDefault.rtl
        CjkDefault.tokenize
        CjkDefault.regex
        CjkDefault.ec
        let str1 = CjkDefault().encode("qwerttyu - -666")
        @Assert(src, false)
        @Assert(str1.size, 2)
    }

    @TestCase
    public func CommonTest4(): Unit {
        let src = LangCyrillic().rtl
        let src1 = LangCyrillic().tokenize
        let str1 = LangCyrillic().encode("qwerttyu - -666 9999 9")
        @Assert(src, false)
        @Assert(src1, "")
        @Assert(str1.size, 4)
    }

   
}
