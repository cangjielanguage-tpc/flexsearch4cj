from ohos import system_date_time.*
public class TestFuncIndex {
    public func IndexInit(): Index {
        var options=IndexOptions()
        options.tokenize = "strict"
        options.resolution = 1
        options.contextDepth = 1
        options.contextBidirectional = false
        options.contextResolution = 1
        options.optimize = false
        options.encode = {str: String => ArrayList<String>(str.toAsciiLower())}
        options.matcher = LangEN().matcher
        options.stemmer = LangEN().stemmer
        options.filter = LangEN().filter
        var index = Index(options)
        for (i in 0..indexData.size) {
          index.add(i.toString(), indexData[i]);
        }
        return index
    }
    public func getNoneIndex():Index{
        var options=IndexOptions()
        var index = Index(options)
        return index
    }
    public func addData(index:Index): Index {
        return index
    }
    public func test_queryDupes_01(index: Index) {
      let nums = [10, 100, 1000, 10000,100000,1000000];
      for (count in nums) {
        let start=SystemDateTime.getTime(isNano:true)
        for (indexs in 0..count) {
          index.search(querys: "gulliver gulliver gulliver");
        }
        let end = SystemDateTime.getTime(isNano:true)
        AppLog.info("[ PASSED ] CASE: test_queryDupes_01_${count} :${(end-start)/count} ns/op\n")
      }
    }
    public func test_queryDupes_02(index: Index) {
      let nums = [10, 100, 1000, 10000,100000,1000000];
      for (count in nums) {
        let start = SystemDateTime.getTime(isNano:true)
        for (indexs in 0..count) {
          index.search(querys: "italians homunceletino italians homunceletino");
        }
        let end = SystemDateTime.getTime(isNano:true)
        AppLog.info("[ PASSED ] CASE: test_queryDupes_02_${count} :${(end-start)/count} ns/op\n")
      }
    }
    public func test_queryLong_01(index: Index) {
      let nums = [10, 100, 1000, 10000,100000,1000000];
      for (count in nums) {
        let start = SystemDateTime.getTime(isNano:true)
        for (indexs in 0..count) {
          index.search(querys: "there were six spanish pieces of four pistoles");
        }
        let end = SystemDateTime.getTime(isNano:true)
        AppLog.info("[ PASSED ] CASE: test_queryLong_01_${count} :${(end-start)/count} ns/op\n")
      }
    }
    public func test_queryLong_02(index: Index) {
      let nums = [10, 100, 1000, 10000,100000,1000000];
      for (count in nums) {
        let start = SystemDateTime.getTime(isNano:true)
        for (indexs in 0..count) {
          index.search(querys: "glumdalclitch and i attended the king and queen in a progress");
        }
        let end = SystemDateTime.getTime(isNano:true)
        AppLog.info("[ PASSED ] CASE: test_queryLong_02_${count} :${(end-start)/count} ns/op\n")
      }
    }
    public func test_queryLong_03(index: Index) {
      let nums = [10, 100, 1000, 10000,100000,1000000];
      for (count in nums) {
        let start = SystemDateTime.getTime(isNano:true)
        for (indexs in 0..count) {
          index.search(querys: "only in this island of luggnagg the appetite for living was not so eager");
        }
        let end = SystemDateTime.getTime(isNano:true)
        AppLog.info("[ PASSED ] CASE: test_queryLong_03_${count} :${(end-start)/count} ns/op\n")
      }
    }
    public func test_queryMulti_01(index: Index) {
      let nums = [10, 100, 1000, 10000,100000,1000000];
      for (count in nums) {
        let start = SystemDateTime.getTime(isNano:true)
        for (indexs in 0..count) {
          index.search(querys: "italians homunceletino");
        }
        let end = SystemDateTime.getTime(isNano:true)
        AppLog.info("[ PASSED ] CASE: test_queryMulti_01_${count} :${(end-start)/count} ns/op\n")
      }
    }
    public func test_queryMulti_02(index: Index) {
      let nums = [10, 100, 1000, 10000,100000,1000000];
      for (count in nums) {
        let start = SystemDateTime.getTime(isNano:true)
        for (indexs in 0..count) {
          index.search(querys: "theodorus vangrult");
        }
        let end = SystemDateTime.getTime(isNano:true)
        AppLog.info("[ PASSED ] CASE: test_queryMulti_02_${count} :${(end-start)/count} ns/op\n")
      }
    }
    public func test_queryMulti_03(index: Index) {
      let nums = [10, 100, 1000, 10000,100000,1000000];
      for (count in nums) {
        let start = SystemDateTime.getTime(isNano:true)
        for (indexs in 0..count) {
          index.search(querys: "virtuous houyhnhnms");
        }
        let end = SystemDateTime.getTime(isNano:true)
        AppLog.info("[ PASSED ] CASE: test_queryMulti_03_${count} :${(end-start)/count} ns/op\n")
      }
    }
    public func test_queryMulti_04(index: Index) {
      let nums = [10, 100, 1000, 10000,100000,1000000];
      for (count in nums) {
        let start = SystemDateTime.getTime(isNano:true)
        for (indexs in 0..count) {
          index.search(querys: "creature discovered");
        }
        let end = SystemDateTime.getTime(isNano:true)
        AppLog.info("[ PASSED ] CASE: test_queryMulti_04_${count} :${(end-start)/count} ns/op\n")
      }
    }
    public func test_queryMulti_05(index: Index) {
      let nums = [10, 100, 1000, 10000,100000,1000000];
      for (count in nums) {
        let start = SystemDateTime.getTime(isNano:true)
        for (indexs in 0..count) {
          index.search(querys: "lord high chancellor");
        }
        let end = SystemDateTime.getTime(isNano:true)
        AppLog.info("[ PASSED ] CASE: test_queryMulti_05_${count} :${(end-start)/count} ns/op\n")
      }
    }
    public func test_queryNotFound_01(index: Index) {
      let nums = [10, 100, 1000, 10000,100000,1000000];
      for (count in nums) {
        let start = SystemDateTime.getTime(isNano:true)
        for (indexs in 0..count) {
          index.search(querys: "undefined");
        }
        let end = SystemDateTime.getTime(isNano:true)
        AppLog.info("[ PASSED ] CASE: test_queryNotFound_01_${count} :${(end-start)/count} ns/op\n")
      }
    }
    public func test_queryNotFound_02(index: Index) {
      let nums = [10, 100, 1000, 10000,100000,1000000];
      for (count in nums) {
        let start = SystemDateTime.getTime(isNano:true)
        for (indexs in 0..count) {
          index.search(querys: "undefineda undefinedb undefinedc");
        }
        let end = SystemDateTime.getTime(isNano:true)
        AppLog.info("[ PASSED ] CASE: test_queryNotFound_02_${count} :${(end-start)/count} ns/op\n")
      }
    }
    public func test_queryNotFound_03(index: Index) {
      let nums = [10, 100, 1000, 10000,100000,1000000];
      for (count in nums) {
        let start = SystemDateTime.getTime(isNano:true)
        for (indexs in 0..count) {
          index.search(querys: "lord high undefined");
        }
        let end = SystemDateTime.getTime(isNano:true)
        AppLog.info("[ PASSED ] CASE: test_queryNotFound_03_${count} :${(end-start)/count} ns/op\n")
      }
    }
    public func test_querySingle_01(index: Index) {
      let nums = [10, 100, 1000, 10000,100000,1000000];
      for (count in nums) {
        let start = SystemDateTime.getTime(isNano:true)
        for (indexs in 0..count) {
          index.search(querys: "gulliver");
        }
        let end = SystemDateTime.getTime(isNano:true)
        AppLog.info("[ PASSED ] CASE: test_querySingle_01_${count} :${(end-start)/count} ns/op\n")
      }
    }
    public func test_querySingle_02(index: Index) {
      let nums = [10, 100, 1000, 10000,100000,1000000];
      for (count in nums) {
        let start = SystemDateTime.getTime(isNano:true)
        for (indexs in 0..count) {
          index.search(querys: "great");
        }
        let end = SystemDateTime.getTime(isNano:true)
        AppLog.info("[ PASSED ] CASE: test_querySingle_02_${count} :${(end-start)/count} ns/op\n")
      }
    }
    public func test_querySingle_03(index: Index) {
      let nums = [10, 100, 1000, 10000,100000,1000000];
      for (count in nums) {
        let start = SystemDateTime.getTime(isNano:true)
        for (indexs in 0..count) {
          index.search(querys: "country");
        }
        let end = SystemDateTime.getTime(isNano:true)
        AppLog.info("[ PASSED ] CASE: test_querySingle_03_${count} :${(end-start)/count} ns/op\n")
      }
    }
    public func test_querySingle_04(index: Index) {
      let nums = [10, 100, 1000, 10000,100000,1000000];
      for (count in nums) {
        let start = SystemDateTime.getTime(isNano:true)
        for (indexs in 0..count) {
          index.search(querys: "time");
        }
        let end = SystemDateTime.getTime(isNano:true)
        AppLog.info("[ PASSED ] CASE: test_querySingle_04_${count} :${(end-start)/count} ns/op\n")
      }
    }
    public func test_querySingle_05(index: Index) {
      let nums = [10, 100, 1000, 10000,100000,1000000];
      for (count in nums) {
        let start = SystemDateTime.getTime(isNano:true)
        for (indexs in 0..count) {
          index.search(querys: "people");
        }
        let end = SystemDateTime.getTime(isNano:true)
        AppLog.info("[ PASSED ] CASE: test_querySingle_05_${count} :${(end-start)/count} ns/op\n")
      }
    }
    public func test_querySingle_06(index: Index) {
      let nums = [10, 100, 1000, 10000,100000,1000000];
      for (count in nums) {
        let start = SystemDateTime.getTime(isNano:true)
        for (indexs in 0..count) {
          index.search(querys: "little");
        }
        let end = SystemDateTime.getTime(isNano:true)
        AppLog.info("[ PASSED ] CASE: test_querySingle_06_${count} :${(end-start)/count} ns/op\n")
      }
    }
    public func test_querySingle_07(index: Index) {
      let nums = [10, 100, 1000, 10000,100000,1000000];
      for (count in nums) {
        let start = SystemDateTime.getTime(isNano:true)
        for (indexs in 0..count) {
          index.search(querys: "master");
        }
        let end = SystemDateTime.getTime(isNano:true)
        AppLog.info("[ PASSED ] CASE: test_querySingle_07_${count} :${(end-start)/count} ns/op\n")
      }
    }
    public func test_querySingle_08(index: Index) {
      let nums = [10, 100, 1000, 10000,100000,1000000];
      for (count in nums) {
        let start = SystemDateTime.getTime(isNano:true)
        for (indexs in 0..count) {
          index.search(querys: "took");
        }
        let end = SystemDateTime.getTime(isNano:true)
        AppLog.info("[ PASSED ] CASE: test_querySingle_08_${count} :${(end-start)/count} ns/op\n")
      }
    }
    public func test_querySingle_09(index: Index) {
      let nums = [10, 100, 1000, 10000,100000,1000000];
      for (count in nums) {
        let start = SystemDateTime.getTime(isNano:true)
        for (indexs in 0..count) {
          index.search(querys: "feet");
        }
        let end = SystemDateTime.getTime(isNano:true)
        AppLog.info("[ PASSED ] CASE: test_querySingle_09_${count} :${(end-start)/count} ns/op\n")
      }
    }
    public func test_querySingle_10(index: Index) {
      let nums = [10, 100, 1000, 10000,100000,1000000];
      for (count in nums) {
        let start = SystemDateTime.getTime(isNano:true)
        for (indexs in 0..count) {
          index.search(querys: "houyhnhnms");
        }
        let end = SystemDateTime.getTime(isNano:true)
        AppLog.info("[ PASSED ] CASE: test_querySingle_10_${count} :${(end-start)/count} ns/op\n")
      }
    }
}
















