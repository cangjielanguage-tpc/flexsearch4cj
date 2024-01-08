// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from flexSearch4cj import flexSearch4cj.*
from std import math.*
from std import unittest.*
from std import unittest.testmacro.*
from std import collection.*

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
        let data = ArrayList<String>(105)
        let data1 = ArrayList<String>(10)
        let src = Commons.sortByLengthDowns(data,data1)
        @Assert(src, 0)
    }

    @TestCase
    public func CommonTest2(): Unit {
        let data = ArrayList<String>(0)
        let data1 = ArrayList<String>(6)
        let src = Commons.sortByLengthDowns(data,data1)
        @Assert(src, 0)
    }

    @TestCase
    public func CommonTest3(): Unit {
        let data = ArrayList<String>(10)
        let data1 = ArrayList<String>(10)
        let src = Commons.sortByLengthDowns(data,data1)
        @Assert(src, 0)
    }


}
public open class Commons <: Common {

    protected static func sortByLengthDowns(a: ArrayList<String>, b: ArrayList<String>): Int64 {
        return Commons.sortByLengthDown(a,b)
    }
}