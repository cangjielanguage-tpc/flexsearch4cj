// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from flexSearch4cj import flexSearch4cj.*
from std import collection.*
from encoding import json.*
from std import unittest.*
from std import unittest.testmacro.*

var data=HashMap<String, Any>()

main() {
    var curOptions=getIndexOptionDefault()
    var index01 = Index(curOptions)
    let indexNew = Index(curOptions)
    index01.add("add01","content01")
    index01.exportIndex(CallbackExportIndex)
    indexNew.importIndex("reg", data)
    indexNew.importIndex("cfg", data)
    indexNew.importIndex("map", data)
    indexNew.importIndex("ctx", data)
    indexNew.importIndex("oos", data)
    var re=indexNew.search(querys:"content01")
    @Assert(re,ArrayList<String>(["add01"]
    ))
    return 0
}
public func CallbackExportIndex(id: String, pojo: HashMap<String, Any>):Unit {
    data.put(id,pojo[id])
}

public func getIndexOptionDefault():IndexOptions{
    var option_Index=Preset.DEFAULT.getIndexOptions()
    return option_Index
}