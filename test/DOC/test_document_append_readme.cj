// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import unittest.testmacro.*
from std import collection.*
from encoding import json.*

main() {
    var doc = DocumentTestAppendReadme()
    doc.execute()
    doc.printResult()
    return 0
    return 0
}

@Test
public class DocumentTestAppendReadme {
    var jv: JsonValue = JsonValue.fromStr(
      ##"{
        "id":"id0",
        "tag":["tag1","tag2","tag3"],
        "str1":"val1",
        "arr2":["v21","v22","v23"],
        "arr3":[
          {"k3":"v31","k311":"v311"},
          {"k3":"v32"},
          {"k3":"v33"}
        ],
        "obj4":{
          "k41":"v41",
          "k42":"v42",
          "obj43":{
            "obj431":"v431",
            "obj432":"v432",
            "obj433":"v433"
          }
        }
      }"##)

    var jvAppend: JsonValue = JsonValue.fromStr(
      ##"{
        "tag":["tag4"],
        "str1":"val2",
        "arr2":["v223"]
      }"##)

    @TestCase
    public func testDocumentAppend01(): Unit {
        var flag = 0
        var documentOption = DocumentOptions()
        documentOption.id = "id"
        documentOption.tag = "tag[]"
        documentOption.index = ["str1","arr2[]"]
        documentOption.store = ["arr3[]:k3","obj4:obj43:obj433"]
        var search = IndexOptionsForDocumentSearch()
        search.document = documentOption
        var d: Document = Document(search)
        try {
          d.add(jv)
          d.append(jvAppend, id: "id")
        } catch(e: Exception) {
          flag = 1
        }
        @Assert(flag, 0)
    }
}
