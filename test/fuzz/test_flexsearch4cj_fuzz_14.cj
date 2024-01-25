// 3rd_party_lib:flexSearch4cj/build/flexSearch4cj

from fuzz import fuzz.*
from flexSearch4cj import flexSearch4cj.*
from encoding import json.*
from std import collection.*

public func fuzzFunc_Document_searchAsync(dp:DataProvider):Int32 {
    var options_Document=Preset.DEFAULT.getDocumentOptions()
    options_Document.document=getDocumentOption()
    options_Document.optimize=true
    options_Document.encode=CharsetCjkDefault.encode
    var index02 = Document(options_Document)
    var str=dp.consumeString(1024)

    var data01=JsonObject(HashMap<String,JsonValue>([
                                                       ("url",JsonString("${str}")),
                                                       ("tag",JsonString("${str}")),
                                                       ("title",JsonString("${str}")),
                                                       ("content",JsonString("${str}"))
                                                    ]))
    index02.add(data01,id:Option<String>.Some("id01"))
    try{
        index02.searchAsync(query:"${str}")
    }catch(e:Exception){}
    return 0
}

main(){
    Fuzzer(fuzzFunc_Document_searchAsync).startFuzz()
    0
}
public func getDocumentOption():DocumentOptions{
    var option_Document=DocumentOptions()
    option_Document.id="url"
    option_Document.tag="tag"
    option_Document.index=Array<String>(["title", "content"])
    option_Document.store=Array<String>(["url", "title"])
    return option_Document
}