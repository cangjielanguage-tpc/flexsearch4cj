// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from flexSearch4cj import flexSearch4cj.*
from std import math.*
from std import collection.*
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
        let data = ArrayList<ArrayList<String>>(10)
        let src = Commons.concats(data)
        @Assert(src.size, 0)
    }

    @TestCase
    public func CommonTest2(): Unit {
        let data = ArrayList<ArrayList<String>>(1)
        let src = Commons.concats(data)
        @Assert(src.size, 0)
    }

    @TestCase
    public func CommonTest3(): Unit {
        let data = ArrayList<ArrayList<String>>(10000)
        let src = Commons.concats(data)
        @Assert(src.size, 0)
    }


}

public open class Commons <: Common {

    protected static func concats(arrays: ArrayList<ArrayList<String>>): ArrayList<String> {
        return Commons.concat(arrays)
    }
}
