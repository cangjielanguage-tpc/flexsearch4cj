// 3rd_party_lib:flexSearch4cj/build/flexSearch4cj

from fuzz import fuzz.*
from flexSearch4cj import flexSearch4cj.*
from std import collection.*

public func fuzzFunc_Index_addAsync(dp:DataProvider):Int32 {
    let option_Index=Preset.DEFAULT.getIndexOptions()
    var index01 = Index(option_Index)
    try{
        index01.addAsync(dp.consumeString(1024),dp.consumeString(1024))
    }catch(e:Exception){}
    return 0
}

main(){
    Fuzzer(fuzzFunc_Index_addAsync).startFuzz()
    0
}