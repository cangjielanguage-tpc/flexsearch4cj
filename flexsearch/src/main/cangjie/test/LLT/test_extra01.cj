//// EXEC: cjc %import-path %L %l %f
//// EXEC: ./main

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
        // var s1 = Index()
        IndexInterface.matcher = ArrayList<Regex>(Regex("\\s+"))
        IndexInterface.stemmer = ArrayList<Regex>(Regex("\\s+"))
        let res = pipeline("dqeqwddad78797",None,None,true)
        @Assert(res.toString(), "[dqeqwdad78797]")
    }

    public func testIndex02(): Unit {
        // var s1 = Index()
        IndexInterface.matcher = ArrayList<Regex>(Regex("\\s+"))
        IndexInterface.stemmer = ArrayList<Regex>(Regex("\\s+"))
        let res = pipeline("dqeqwddad78797",None,None,false)
        @Assert(res.toString(), "[dqeqwddad78797]")
    }

    public func testIndex03(): Unit {
        IndexInterface.matcher = ArrayList<Regex>(Regex("\\s+"))
        IndexInterface.stemmer = ArrayList<Regex>(Regex("\\s+"))
        let res = pipeline("dqeqwddad78797",None,None,false)
        @Assert(res.toString(), "[dqeqwddad78797]")
    }

    public func testIndex04(): Unit {
        let res = pipeline("dqeqwddad78797",[(Regex("dsad"),"")],None,false)
        @Assert(res.toString(), "[dqeqwddad78797]")
    }

    public func testIndex05(): Unit {
        let res = pipeline("dqeqwddad78797",[(Regex("\\s+"),"")],None,false)
        @Assert(res.toString(), "[dqeqwddad78797]")
    }

    public func testIndex06(): Unit {
        let res = pipeline("dqeqwddad78797",[(Regex("dsad"),"")],None,false)
        @Assert(res.toString(), "[dqeqwddad78797]")
    }

    public func testIndex07(): Unit {
        let res = pipeline("dqeqwddad78797",[(Regex("\\s+"),"")],Regex("dsa"),false)
        @Assert(res.toString(), "[dqeqwddad78797]")
    }
}