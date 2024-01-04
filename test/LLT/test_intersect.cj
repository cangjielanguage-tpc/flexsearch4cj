// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import unittest.testmacro.*
from std import collection.*

main(): Int64 {
    let testIntersect01 = TestIntersect01()
    testIntersect01.testIntersect01()
    testIntersect01.testIntersectUnion01()
    return 0
}

@Test
public class TestIntersect01 {

    @TestCase
    public func testIntersect01(): Unit {
        let arr3 = ArrayList<ArrayList<ArrayList<String>>>()
        let arr2 = ArrayList<ArrayList<String>>()
        let arr = ArrayList<String>()
        arr.append("112421")
        arr.append("3332")
        arr2.append(arr)
        arr3.append(arr2)
        let res = Intersects.intersects(arr3, 10, 2, suggest:false)
        @Assert(res.size, 0)
    }

    @TestCase
    public func testIntersectUnion01(): Unit {
        let arr = ArrayList<String>()
        let arr_1 = ArrayList<String>()
        let arr2 = ArrayList<ArrayList<String>>()
        arr.append("112421")
        arr_1.append("123")
        arr2.append(arr_1)
        let res = Intersects.intersectUnions(arr, arr2)
        @Assert(res.size, 0)
    }
    
}

public open class Intersects <: Intersect {

    protected static func intersectUnions(mandatory: ArrayList<String>, arrays: ArrayList<ArrayList<String>>): ArrayList<String> {
         return Intersects.intersectUnion(mandatory,arrays)
    }

    protected static func intersects(arrays: ArrayList<ArrayList<ArrayList<String>>>, limit: Int64, offset: Int64, suggest!: Bool = false): ArrayList<String> {
        return Intersects.intersect(arrays,limit,offset,suggest:suggest)
    }
}
