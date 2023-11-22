// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import unittest.testmacro.*
from std import collection.*

main(): Int64 {
    let testPreset01 = TestPreset01()
    testPreset01.testApplyPreset01()
    testPreset01.testApplyPreset02()
    return 0
}

@Test
public class TestPreset01 {

    @TestCase
    public func testApplyPreset01(): Unit {
        let res: HashMap<String, Any> = Preset.apply_preset("memory")
        println(res.keys().toArray()[0])
        let values: Array<Any> = res.values().toArray()
        if (values[0] is String) {
            println((values[0] as String).getOrThrow())
        }
        @Assert(res.keys().toArray()[0], "charset")
        @Assert((values[0] as String).getOrThrow(), "latin:extra")
    }
    
    @TestCase
    public func testApplyPreset02(): Unit {
        let source: HashMap<String, Any> = HashMap<String, Any>()
        source.put("a", '1')
        source.put("b", "ab")
        let res: HashMap<String, Any> = Preset.apply_preset(source)
        println(res.keys().toArray()[0])
        let values: Array<Any> = res.values().toArray()
        if (values[0] is Char) {
            println((values[0] as Char).getOrThrow())
        }
        @Assert(res.keys().toArray()[0], "a")
        @Assert((values[0] as Char).getOrThrow(), '1')
    }
}
