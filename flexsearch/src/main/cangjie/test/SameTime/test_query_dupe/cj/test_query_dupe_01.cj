from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import unittest.testmacro.*
from std import collection.*
from std import regex.*
from std import runtime.*
from std import time.*
from encoding import json.*
let lib = Suite()
main() {
    runBench_queryDupe_01(100,10000)
    runBench_queryDupe_01(300,10000)
    runBench_queryDupe_01(500,10000)
    runBench_queryDupe_01(100,20000)
    runBench_queryDupe_01(500,20000)
    0
}
func runBench_queryDupe_01(threadCount:Int64,loopCount:Int64){
    let futures = ArrayList<Future<ArrayList<String>>>()
    let start = DateTime.now()
    for(_ in 0..threadCount) {
        var thread :Future<ArrayList<String>>= spawn {
                    var result=ArrayList<String>()
                    for (_ in 0..loopCount) {
                        let re_tmp=lib.query("I made the Captain a very low bow, and then turning to the Dutchman, said, I was sorry to find more mercy in a heathen, than in a brother Christian")
                        if(re_tmp==ArrayList<String>(["1378"])){
                            result.append("success")
                        }else{
                            result.append("fail")
                        }
                    }
                    return result
                }
        futures.append(thread)
    }

    for (f in futures) {
        f.get()
    }
    let end = Float64(Duration.since(start).toNanoseconds()) / 1000000000.0
    var count_fail=0
    for (f in futures){
        var temp_re=f.get()
        for (j in temp_re){
            if(j!="success"){
                count_fail+=1
            }
        }
    }
    println("test_queryDupe_01_${threadCount}*${loopCount} TPS: ${Int64(Float64((threadCount*loopCount))/end)} FailRate: ${count_fail/(threadCount*loopCount)*100} %")
}