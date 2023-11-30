// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import unittest.testmacro.*
from std import collection.*
from encoding import json.*

main(): Int64 {
    let testPreset01 = TestPreset01()
    testPreset01.testApplyPreset01()
    testPreset01.testApplyPreset02()
    return 0
}

@Test
public class TestPreset01 {

    public static let source: JsonObject = JsonValue.fromStr(##"{

    "zs": {
        "charset": "cjk:extra",
        "resolution": 3,
        "minlength": 4,
        "fastupdate": false
    }
}"##).asObject()

    @TestCase
    public func testApplyPreset01(): Unit {
        let res: JsonValue = Preset.applyPreset("memory")
        @Assert(res.asObject().containsKey("charset"), true)
        @Assert(res.asObject().containsKey("resolution"), true)
    }
    
    @TestCase
    public func testApplyPreset02(): Unit {
        let res: JsonValue = Preset.applyPreset(source)
        @Assert(res.asObject().containsKey("zs"), true)
    }
}
