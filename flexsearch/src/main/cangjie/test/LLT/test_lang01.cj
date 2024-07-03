// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import unittest.testmacro.*
from std import collection.*
main() {
    let test = LangTest()
    test.LangTest1()
    return 0
}

@Test
public class LangTest {

    @TestCase
    public func LangTest1(): Unit {
        let res: ArrayList<String> = CharsetOptions.Advanced.encode("世界美妙，走向世界3.1415926")
        @Assert(res.toString(), "[3, 1415926]")
    }
}
