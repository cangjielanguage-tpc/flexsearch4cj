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
        var returnTag = false
        try {
            let src = Common.createObjectArray(-100)
        }catch(e: IllegalArgumentException) {
            returnTag = true
        }
        @Assert(returnTag, true)
    }

    @TestCase
    public func CommonTest2(): Unit {
        let src = Common.createObjectArray(10000)
        @Assert(src.size, 10000)
    }

    @TestCase
    public func CommonTest3(): Unit {
        let src = Common.createObjectArray(0)
        @Assert(src.size, 0)
    }



}
