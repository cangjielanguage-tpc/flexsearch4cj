// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from flexSearch4cj import flexSearch4cj.*
from std import math.*
from std import unittest.*
from std import unittest.testmacro.*
main() {
    let test = CommonTest()
    test.CommonTest1()
    test.CommonTest2()
    test.CommonTest3()
    return 0
}

@Test
public class CommonTest {

    @TestCase
    public func CommonTest1(): Unit {
        let src = Common.is_function("12132")
        @Assert(src, true)
    }

    @TestCase
    public func CommonTest2(): Unit {
        let src = Common.is_function(796)
        @Assert(src, true)
    }

    @TestCase
    public func CommonTest3(): Unit {
        let src = Common.is_function(Object())
        @Assert(src, true)
    }


}
