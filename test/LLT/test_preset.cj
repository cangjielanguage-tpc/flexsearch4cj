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

    @TestCase
    public func testApplyPreset01(): Unit {
        let res = Preset.MEMORY
        var sc = res.getIndexOptions()
        @Assert(sc.rtl,false)
    }
    
    @TestCase
    public func testApplyPreset02(): Unit {
        let res = Preset.PERFORMANCE
        var sc = res.getIndexOptions()
        @Assert(sc.optimize,false)
    }
}
