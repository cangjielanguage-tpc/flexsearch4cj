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
        let sc = ##"{
  "memory": {
    "charset": "latin:extra",
    "resolution": 3,
    "minlength": 4,
    "fastupdate": false
  }
}"##
        let src = Common.parseOption(JsonValue.fromStr(sc), false)
        @Assert(sc, src)
    }

    @TestCase
    public func CommonTest2(): Unit {
        let sc = ##"{
  "!@@$%^&*)))-----": {
    "charset": "latin:extra",
    "resolution": 3,
    "minlength": 4,
    "fastupdate": false
  }
}"##
        let src = Common.parseOption(JsonValue.fromStr(sc), false)
        @Assert(sc, src)
    }

    @TestCase
    public func CommonTest3(): Unit {
        let sc = ##"{
  "你好中国": {
    "charset": "latin:extra",
    "resolution": 3,
    "minlength": 4,
    "fastupdate": false
  }
}"##
        let src = Common.parseOption(JsonValue.fromStr(sc), false)
        @Assert(sc, src)
    }

    @TestCase
    public func CommonTest4(): Unit {
        let sc = ##"{
  "你好中国!@@$%^&*)))-----": {
    "charset": "latin:extra",
    "resolution": 3,
    "minlength": 4,
    "fastupdate": false
  }
}"##
        let src = Common.parseOption(JsonValue.fromStr(sc), false)
        @Assert(sc, src)
    }

    @TestCase
    public func CommonTest5(): Unit {
        let sc = ##"{
  "": {
    "charset": "latin:extra",
    "resolution": 3,
    "minlength": 4,
    "fastupdate": false
  }
}"##
        let src = Common.parseOption(JsonValue.fromStr(sc), false)
        @Assert(sc, src)
    }

}
