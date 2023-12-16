// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import collection.*
from encoding import json.*
from std import unittest.testmacro.*
from std import sync.sleep
from std import time.{Duration, DurationExtension}

main(): Int64 {
    let testIndexs01 = TestIndexs()
    testIndexs01.testIndexs()
    return 0
}
@Test
public class TestIndexs {
 @TestCase
    public func testIndexs(): Unit {
        var Indexs11 = IndexOptions()
        Indexs11.fastupdate = false
        let res = Indexs(Indexs11)
        sleep(100*Duration.millisecond)
        res.appendAsync("1",JsonString("qq"), callbackfuncs)
        sleep(100*Duration.millisecond)
        res.addAsync("2",JsonString("ac"), callbackfuncs)
        sleep(100*Duration.millisecond)
        res.removeAsync(callbackfuncs,"1")
        sleep(100*Duration.millisecond)
        res.updateAsync("2",JsonString("udpateIndex"), callbackfuncs)
        sleep(100*Duration.millisecond)
        res.searchAsync(callbacksearchfuncs,querys:"udpateIndex")
        sleep(100*Duration.millisecond)
        res.containAsync("2",callbackcontainfuncoss)
        
        println(res.search(querys:"qq"))
        @Assert(res.contain("2"), true)
    }
}
func callbackfuncs(src: Indexs) {
}

public func callbackcontainfuncoss(src: Bool) {
    println("*---->${src}")
}

func callbacksearchfuncs(src: ArrayList<String>) {
    println("*---->${src}")
}