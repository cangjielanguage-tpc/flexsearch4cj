// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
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
        let src = (Common.create_object() as Object).getOrThrow()
        let src1 = (Common.create_object() as Object).getOrThrow()
        @Assert(refEq(src, src1), false)
    }

    
}
