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
        let data = Array<Any>(105, item: unsafe { zeroValue<Any>() })
        let data1 = Array<Any>(10, item: unsafe { zeroValue<Any>() })
        let src = Common.sort_by_length_down(data,data1)
        @Assert(src, -95)
    }

    @TestCase
    public func CommonTest2(): Unit {
        let data = Array<Any>(0, item: unsafe { zeroValue<Any>() })
        let data1 = Array<Any>(6, item: unsafe { zeroValue<Any>() })
        let src = Common.sort_by_length_down(data,data1)
        @Assert(src, 6)
    }

    @TestCase
    public func CommonTest3(): Unit {
        let data = Array<Any>(10, item: unsafe { zeroValue<Any>() })
        let data1 = Array<Any>(10, item: unsafe { zeroValue<Any>() })
        let src = Common.sort_by_length_down(data,data1)
        @Assert(src, 0)
    }


}
