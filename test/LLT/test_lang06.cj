// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import unittest.testmacro.*
from flexSearch4cj import lang.*
main() {
    let test = CommonTest()
    test.CommonTest1()
    test.CommonTest2()
    test.CommonTest3()
    test.CommonTest4()
    test.CommonTest5()
    test.CommonTest6()
    test.CommonTest7()
    test.CommonTest8()
    return 0
}

@Test
public class CommonTest {

    @TestCase
    public func CommonTest1(): Unit {
        let src = Langat().filter
        @Assert(src.size, 129)
    }

    @TestCase
    public func CommonTest2(): Unit {
        let src = Langat().stemmer
        @Assert(src.size, 18)
    }

    @TestCase
    public func CommonTest3(): Unit {
        let src = Langde().filter
        @Assert(src.size, 129)
    }

    @TestCase
    public func CommonTest4(): Unit {
        let src = Langde().stemmer
        @Assert(src.size, 20)
    }

    @TestCase
    public func CommonTest5(): Unit {
        let src = Langen().filter
        @Assert(src.size, 174)
    }

    @TestCase
    public func CommonTest6(): Unit {
        let src = Langen().stemmer
        @Assert(src.size, 46)
    }

    @TestCase
    public func CommonTest7(): Unit {
        let src = Langus().filter
        @Assert(src.size, 174)
    }

    @TestCase
    public func CommonTest8(): Unit {
        let src = Langus().stemmer
        @Assert(src.size, 46)
    }
}
