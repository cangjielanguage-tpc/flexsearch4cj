// 3rd_party_lib:flexSearch4cj/build/flexSearch4cj/
// 3rd_party_lib_ohos:flexSearch4cj/build/aarch64-linux-ohos/flexSearch4cj
// dependence: ../flexSearch_common_Values.cj

@Test
public class TestDocument{
    /***
        基础用法
    ***/
    var options_Document=getDocumentOptionDefault()
    var documentIndex01 = Document(options_Document)
    var docData=getDocData()
    public override func beforeEach(): Unit {
        documentIndex01 = Document(options_Document)
        for (i in docData){
            documentIndex01.add(i)
        }
    }
    @TestCase
    func L1_0_test_Document_Basic_01(): Unit {
         var searchOption=SearchOptions()
         searchOption.index=ArrayList<String>(["content"])
         var re= documentIndex01.search(query:"房地产",options:searchOption)
         var re_exp=ArrayList<ArrayList<String>>([ArrayList<String>(["{\"field\":\"content\",\"result\": [url1, url2, url3, url4, url6, url7, url8, url9]}"])])
         @Assert(re,re_exp)
    }

    @TestCase
    func L1_0_test_Document_Basic_02(): Unit {
        var searchOption=SearchOptions()
        searchOption.index=ArrayList<String>(["title","content"])
        var re= documentIndex01.search(query:"房地产",options:searchOption)
        var re_exp=ArrayList<ArrayList<String>>([
                                                     ArrayList<String>(["{\"field\":\"title\",\"result\": [url1, url9, url10]}"]),
                                                     ArrayList<String>(["{\"field\":\"content\",\"result\": [url1, url2, url3, url4, url6, url7, url8, url9]}"])
                                                ])
        @Assert(re,re_exp)
    }
    @TestCase
    func L1_0_test_Document_Basic_03(): Unit {
        var searchOption=SearchOptions()
        searchOption.tag=Option<Array<String>>.Some(Array<String>(["房产","疫情"]))
        var re= documentIndex01.search(options:searchOption)
        var re_exp=ArrayList<ArrayList<String>>([
                                                    ArrayList<String>(["{\"tag\": \"房产\",\"result\": [url4, url8, url9, url10]}"]),
                                                    ArrayList<String>(["{\"tag\": \"疫情\",\"result\": [url2, url6, url7]}"])
                                                ])
        @Assert(re,re_exp)
    }

    @TestCase
    func L1_0_test_Document_Basic_04(): Unit {
        var searchOption=SearchOptions()
        searchOption.limit=3
        searchOption.offset=0
        var re=documentIndex01.search(query:"房地产", options:searchOption)
        var re_exp=ArrayList<ArrayList<String>>([
                                                    ArrayList<String>(["{\"field\":\"title\",\"result\": [url1, url9, url10]}"]),
                                                    ArrayList<String>(["{\"field\":\"content\",\"result\": [url1, url2, url3]}"])
                                                ])
        @Assert(re,re_exp)
        searchOption.limit=3
        searchOption.offset=3
        re=documentIndex01.search(query:"房地产", options:searchOption)
        re_exp=ArrayList<ArrayList<String>>([ArrayList<String>(["{\"field\":\"content\",\"result\": [url4, url6, url7]}"])])
        @Assert(re,re_exp)

        searchOption.offset=6
        re=documentIndex01.search(query:"房地产", options:searchOption)
        re_exp=ArrayList<ArrayList<String>>([ArrayList<String>(["{\"field\":\"content\",\"result\": [url8, url9]}"])])
        @Assert(re,re_exp)

        searchOption.offset=9
        re=documentIndex01.search(query:"房地产", options:searchOption)
        re_exp=ArrayList<ArrayList<String>>()
        @Assert(re,re_exp)
    }

    @TestCase
    func L1_0_test_Document_Basic_05(): Unit {
        var re=documentIndex01.search(query:"经济")
        var re_exp=ArrayList<ArrayList<String>>([
                                                    ArrayList<String>(["{\"field\":\"title\",\"result\": [url5]}"]),
                                                    ArrayList<String>(["{\"field\":\"content\",\"result\": [url5]}"])
                                                ])
        @Assert(re,re_exp)
        documentIndex01.remove("url5")
        re=documentIndex01.search(query:"经济")
        re_exp=ArrayList<ArrayList<String>>()
        @Assert(re,re_exp)
    }
    @TestCase
    func L1_0_test_Document_Basic_06(): Unit {
        var target=JsonObject(HashMap<String,JsonValue>([("url",JsonString("url55")),
                                                   ("tag",JsonString("更新")),
                                                   ("title",JsonString("更新前")),
                                                   ("content",JsonString("这是更新之前的值"))
                                                  ]))
        documentIndex01.add(target,id:Option<String>.Some("updateTest"))//新增的值
        target=JsonObject(HashMap<String,JsonValue>([("url",JsonString("url2")),
                                                      ("tag",JsonString("疫情")),
                                                      ("title",JsonString("一对母子入境某地确诊,######### update以后的title #########")),
                                                      ("content",JsonString("更新内容陈某，女，31岁，无业，入境前半年一直在某地区居住生活，以居家为主，2-3天外出买菜一次。7月17日凌晨出现咽痛，无发热等其他症状..."))
                                                     ]))
        documentIndex01.update(target,id:"updateTest")
        var re=documentIndex01.search(query:"更新内容")
        //var re_exp=ArrayList<ArrayList<String>>([ArrayList<String>(["[{\"field\":\"content\",\"result\": [updateTest]}]"])])
        var re_exp=ArrayList<ArrayList<String>>([ArrayList<String>(["{\"field\":\"content\",\"result\": [updateTest]}"])])
        @Assert(re,re_exp)
    }

    @TestCase
    func L1_0_test_Document_Basic_07(): Unit {
        var target=JsonObject(HashMap<String,JsonValue>([("url",JsonString("url15")),
                                                       ("tag",JsonString("拼接")),
                                                       ("title",JsonString("拼接前")),
                                                       ("content",JsonString("这是拼接前的值"))
                                                      ]))

        documentIndex01.add(target,id:Option<String>.Some("appendTest"))
        target=JsonObject(HashMap<String,JsonValue>([("url",JsonString("url11")),
                                                       ("tag",JsonString("房产")),
                                                       ("title",JsonString("我是尾接的标题")),
                                                       ("content",JsonString("我是尾接的内容"))
                                                      ]))
        documentIndex01.append(target,id:"appendTest")
        var re=documentIndex01.search(query:"尾接")
        var re_exp=ArrayList<ArrayList<String>>([ArrayList<String>(["{\"field\":\"title\",\"result\": [appendTest]}"]),
                                                 ArrayList<String>(["{\"field\":\"content\",\"result\": [appendTest]}"])])
        @Assert(re,re_exp)
        re=documentIndex01.search(query:"拼接前")
        re_exp=ArrayList<ArrayList<String>>([ArrayList<String>(["{\"field\":\"title\",\"result\": [appendTest]}"]),
                                             ArrayList<String>(["{\"field\":\"content\",\"result\": [appendTest]}"])])
        @Assert(re,re_exp)
    }
    @TestCase
    func L1_0_test_Document_Basic_08(): Unit {
        var target=JsonObject(HashMap<String,JsonValue>([("url",JsonString("url15")),
                                                       ("tag",JsonString("拼接")),
                                                       ("title",JsonString("拼接前")),
                                                       ("content",JsonString("这是拼接前的值"))
                                                      ]))

        documentIndex01.add(target,id:Option<String>.Some("appendTest"))
        target=JsonObject(HashMap<String,JsonValue>([("url",JsonString("url11")),
                                                       ("tag",JsonString("房产")),
                                                       ("title",JsonString("我是尾接的标题")),
                                                       ("content",JsonString("我是尾接的内容"))
                                                      ]))
        documentIndex01.append(target,id:"appendTest01")
        var searchOption=SearchOptions()
        searchOption.index=Option<ArrayList<String>>.Some(ArrayList<String>(["title", "content"]))
        searchOption.enrich=true
        var re=documentIndex01.search(query:"尾接", options:searchOption)
        var re_exp=ArrayList<ArrayList<String>>([
                                                    ArrayList<String>(["{\"field\":\"title\",\"result\": [{\"id\":\"appendTest01\" \"doc\": [{\"url\":\"url11\"}, {\"title\":\"我是尾接的标题\"}]}]}"]),
                                                    ArrayList<String>(["{\"field\":\"content\",\"result\": [{\"id\":\"appendTest01\" \"doc\": [{\"url\":\"url11\"}, {\"title\":\"我是尾接的标题\"}]}]}"])
                                                ])
        @Assert(re,re_exp)
        re=documentIndex01.search(query:"拼接前", options:searchOption)
        re_exp=ArrayList<ArrayList<String>>([
                                                ArrayList<String>(["{\"field\":\"title\",\"result\": [{\"id\":\"appendTest\" \"doc\": [{\"url\":\"url15\"}, {\"title\":\"拼接前\"}]}]}"]),
                                                ArrayList<String>(["{\"field\":\"content\",\"result\": [{\"id\":\"appendTest\" \"doc\": [{\"url\":\"url15\"}, {\"title\":\"拼接前\"}]}]}"])
                                            ])
        @Assert(re,re_exp)
    }
}