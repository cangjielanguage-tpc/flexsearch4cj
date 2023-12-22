// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import unittest.testmacro.*
from std import collection.*
from encoding import json.*

main() {
    var doc = TestImportIndex()
    doc.test01()
    doc.test02()
}

@Test
public class TestImportIndex {

    @TestCase
    public func test01(): Unit {
        var Indexs11 = IndexOptions()
        let res = Indexs(Indexs11)
        var data = FlexSearchPojo()
        data.opt = true
        res.importIndex("res.cfg", data)
        @Assert(res.optimize, true)
        res.importIndex("res.map", data)
        res.importIndex("res.ctx", data)
        res.importIndex("res.oos", data)
        res.importIndex("res.reg", data)
        @Assert(res.fastupdate, false)
    }

    @TestCase
    public func test02(): Unit {
        var Indexs11 = IndexOptions()
        let res = Indexs(Indexs11)
        res.exportIndex("rescfg", CallbackExportIndex,3)
        Indexs11.fastupdate = false
        res.exportIndex("rescfg", CallbackExportIndex,3)
        @Assert(res.fastupdate, true)
    }
}

public func CallbackExportIndex(id: String, pojo: FlexSearchPojo) {

}