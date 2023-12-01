// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from flexSearch4cj import flexSearch4cj.*
from encoding import json.*
from std import unittest.*
from std import unittest.testmacro.*
main() {
    let test = CommonTest()
    test.CommonTest1()
    test.CommonTest2()
    test.CommonTest3()
    test.CommonTest4()
    test.CommonTest5()
    return 0
}

@Test
public class CommonTest {

    @TestCase
    public func CommonTest1(): Unit {
        let src = Common.parseOption(true, false)
        @Assert(src, true)
    }

    @TestCase
    public func CommonTest2(): Unit {
        let src = Common.parseOption(false, false)
        @Assert(false, src)
    }

    @TestCase
    public func CommonTest3(): Unit {
        let src = Common.parseOption(true, true)
        @Assert(src, true)
    }

    @TestCase
    public func CommonTest4(): Unit {
        let src = Common.parseOption(Option<Bool>.None, false)
        @Assert(src, false)
    }

    @TestCase
    public func CommonTest5(): Unit {
        let src = Common.parseOption(Option<Bool>.None, true)
        @Assert(src, true)
    }

}
