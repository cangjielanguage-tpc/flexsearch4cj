// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from flexSearch4cj import flexSearch4cj.*
from encoding import json.*
from std import unittest.*
from std import collection.*
from std import unittest.testmacro.*
main() {
    let test = CommonTest()
    test.CommonTest1()
    return 0
}

@Test
public class CommonTest {

    @TestCase
    public func CommonTest1(): Unit {
        let src = Commons.createObjectArrays(100)
        let src1 = Commons.createObjectArrays(10)
        @Assert(refEq(src, src1), false)
    }
}

public open class Commons <: Common {

    protected static func createObjectArrays(count: Int64): ArrayList<JsonObject> {
        return Commons.createObjectArray(count)
    }
}
