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
        let src = Commons.parseOptions(true, false)
        @Assert(src, true)
    }

    @TestCase
    public func CommonTest2(): Unit {
        let src = Commons.parseOptions(false, false)
        @Assert(false, src)
    }

    @TestCase
    public func CommonTest3(): Unit {
        let src = Commons.parseOptions(true, true)
        @Assert(src, true)
    }

    @TestCase
    public func CommonTest4(): Unit {
        let src = Commons.parseOptions(Option<Bool>.None, false)
        @Assert(src, false)
    }

    @TestCase
    public func CommonTest5(): Unit {
        let src = Commons.parseOptions(Option<Bool>.None, true)
        @Assert(src, true)
    }

}

public open class Commons <: Common {

    protected static func parseOptions(value: ?Bool, default_value: Bool): Bool {
        return Commons.parseOption(value,default_value)
    }
}
