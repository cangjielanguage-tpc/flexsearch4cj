// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

from flexSearch4cj import flexSearch4cj.*
from std import unittest.*
from std import collection.*
from std import unittest.testmacro.*
from std import regex.*
main(): Int64 {
    let testIndex01 = TestIndex()
    testIndex01.testIndex01()
    testIndex01.testIndex02()
    testIndex01.testIndex03()
    testIndex01.testIndex04()
    testIndex01.testIndex05()
    testIndex01.testIndex06()
    testIndex01.testIndex07()
    return 0
}
@Test
public class TestIndex {
 @TestCase
    public func testIndex01(): Unit {
        let res = Index.pipeline("dqeqwddad78797",ArrayList<String>("dsad"),Regex("\\as"),false)
        @Assert(res.toString(), "[dqeqwddad78797]")
    }

    public func testIndex02(): Unit {
        let res = Index.pipeline("dqeqwddad78797",ArrayList<Regex>(Regex("\\s+")),Regex("\\qw"),false)
        @Assert(res.toString(), "[dqe, ddad78797]")
    }

    public func testIndex03(): Unit {
        let res = Index.replace("dqeqwddad78797",ArrayList<String>("78"))
        @Assert(res.toString(), "dqeqwddad78797")
    }

    public func testIndex04(): Unit {
        let res = Index.replace("dqeqwddad78797",ArrayList<Regex>(Regex("\\s+")))
        @Assert(res.toString(), "dqeqwddad78797")
    }

    public func testIndex05(): Unit {
        var sc1 = ArrayList<String>()
        sc1.append("dsad")
        sc1.append("7897")
        var sc2 = HashMap<String, String>()
        sc2.put("dsad", "dasqqw")
        let res = Index.filter(sc1,sc2)
        @Assert(res.toString(), "[7897]")
    }

    public func testIndex06(): Unit {
        var qq = Intersect()
        var sc1 = ArrayList<String>()
        sc1.append("dsa")
        sc1.append("qpkjdks")
        var sc2 = ArrayList<ArrayList<String>>()
        sc2.append(sc1)
        var sc3 = ArrayList<ArrayList<ArrayList<String>>>()
        sc3.append(sc2)
        let res = Intersect.intersect(sc3,6,10,suggest:true)
        @Assert(res.toString(), "[]")
    }

    public func testIndex07(): Unit {
        var sc1 = ArrayList<String>()
        sc1.append("dsa")
        var sc2 = ArrayList<ArrayList<String>>()
        sc2.append(sc1)
        var sc3 = ArrayList<ArrayList<ArrayList<String>>>()
        sc3.append(sc2)
        let res = Intersect.intersectUnion(ArrayList<String>("dsa"),sc3)
        @Assert(res.toString(), "[]")
    }
}