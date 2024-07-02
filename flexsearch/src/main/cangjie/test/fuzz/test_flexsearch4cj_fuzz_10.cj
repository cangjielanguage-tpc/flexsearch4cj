// 3rd_party_lib:flexSearch4cj/build/flexSearch4cj

from fuzz import fuzz.*
from flexSearch4cj import flexSearch4cj.*
from std import collection.*

public func fuzzFunc_Index_removeAsync(dp:DataProvider):Int32 {
    let option_Index=Preset.DEFAULT.getIndexOptions()
    var index01 = Index(option_Index)
    var str=dp.consumeString(1024)
    try{
        index01.add(str,str)
        index01.removeAsync(str)
    }catch(e:Exception){}
    return 0
}

main(){
    Fuzzer(fuzzFunc_Index_removeAsync).startFuzz()
    0
}