// 3rd_party_lib:flexSearch4cj/build/flexSearch4cj
// 3rd_party_lib_ohos:flexSearch4cj/build/aarch64-linux-ohos/flexSearch4cj
// dependence: ../flexSearch_common_Values.cj


@Test
public class TestDocument{
    /***
        基础用法
    ***/
    var options_Document=getDocumentOptionDefault()
    var document01 = Document(options_Document)

    public override func beforeEach(): Unit {
        document01 = Document(options_Document)
    }
    /*无回调*/
    @TestCase
    func L1_0_test_Document_Basic_searchAsync_01(): Unit {
        var docData=getDocDataCur()
        for (i in docData){
            document01.add(i)
        }
         var re= document01.searchAsync(query:"房地产").get()
         var re_exp=ArrayList<ArrayList<String>>([ArrayList<String>(["{\"field\":\"title\",\"result\": [url1, url2]}"]),
                                                  ArrayList<String>(["{\"field\":\"content\",\"result\": [url1, url2]}"])])
         @Assert(re,re_exp)
    }

    @TestCase
    func test_Document_Basic_removeAsync_02(): Unit {
        var docData=getDocDataCur()
        for (i in docData){
            document01.add(i)
        }
        var re=document01.search(query:"房地产")
        var re_exp=ArrayList<ArrayList<String>>([ArrayList<String>(["{\"field\":\"title\",\"result\": [url1, url2]}"]),
                                                  ArrayList<String>(["{\"field\":\"content\",\"result\": [url1, url2]}"])])
        @Assert(re,re_exp)

        document01.removeAsync("url1").get()
        re=document01.search(query:"房地产")
        re_exp=ArrayList<ArrayList<String>>([ArrayList<String>(["{\"field\":\"title\",\"result\": [url2]}"]),
                                             ArrayList<String>(["{\"field\":\"content\",\"result\": [url2]}"])])
        @Assert(re,re_exp)
    }

    @TestCase
    func test_Document_Basic_updateAsync_03(): Unit {
        var target=JsonObject(HashMap<String,JsonValue>([("url",JsonString("url55")),
                                                   ("tag",JsonString("更新")),
                                                   ("title",JsonString("更新前")),
                                                   ("content",JsonString("这是更新之前的值"))
                                                  ]))
        document01.add(target,id:Option<String>.Some("updateTest"))//新增的值
        target=JsonObject(HashMap<String,JsonValue>([("url",JsonString("url2")),
                                                      ("tag",JsonString("疫情")),
                                                      ("title",JsonString("一对母子入境某地确诊,######### update以后的title #########")),
                                                      ("content",JsonString("更新内容陈某，女，31岁，无业，入境前半年一直在某地区居住生活，以居家为主，2-3天外出买菜一次。7月17日凌晨出现咽痛，无发热等其他症状..."))
                                                     ]))
        document01.updateAsync(target,id:"updateTest").get()
        var re=document01.search(query:"更新内容")
        var re_exp=ArrayList<ArrayList<String>>([ArrayList<String>(["{\"field\":\"content\",\"result\": [updateTest]}"])])
        @Assert(re,re_exp)

        re=document01.search(query:"更新前")
        re_exp=ArrayList<ArrayList<String>>()
        @Assert(re,re_exp)
    }

    @TestCase
    func test_Document_Basic_appendAsync_04(): Unit {
        var target=JsonObject(HashMap<String,JsonValue>([("url",JsonString("url15")),
                                                       ("tag",JsonString("拼接")),
                                                       ("title",JsonString("拼接前")),
                                                       ("content",JsonString("这是拼接前的值"))
                                                      ]))

        document01.add(target,id:Option<String>.Some("appendTest"))
        target=JsonObject(HashMap<String,JsonValue>([("url",JsonString("url11")),
                                                       ("tag",JsonString("房产")),
                                                       ("title",JsonString("我是尾接的标题")),
                                                       ("content",JsonString("我是尾接的内容"))
                                                      ]))
        document01.appendAsync(target,id:"appendTest").get()
        var re=document01.search(query:"尾接")
        var re_exp=ArrayList<ArrayList<String>>([ArrayList<String>(["{\"field\":\"title\",\"result\": [appendTest]}"]),
                                                 ArrayList<String>(["{\"field\":\"content\",\"result\": [appendTest]}"])])
        @Assert(re,re_exp)
        re=document01.search(query:"拼接前")
        re_exp=ArrayList<ArrayList<String>>([ArrayList<String>(["{\"field\":\"title\",\"result\": [appendTest]}"]),
                                             ArrayList<String>(["{\"field\":\"content\",\"result\": [appendTest]}"])])
        @Assert(re,re_exp)
    }
}