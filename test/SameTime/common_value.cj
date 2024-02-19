let spliter = Regex("[^a-z]+")
class Suite {
    let lib: Index
    init() {
        let option = IndexOptions()
        option.encode = {str: String => ArrayList<String>(str.toAsciiLower())}
        option.tokenize = "strict"
        option.resolution = 1
        option.minlength = 3
        option.optimize = false
        option.fastupdate = false
        option.contextDepth = 1
        option.contextBidirectional = false
        option.contextResolution = 1
        this.lib = Index(option)
        this.add(text_data)
    }
    func add(data: Array<String>): Unit {
        for (i in 0..data.size) {
            lib.add(i.toString(), data[i])
        }
    }
    func query(query: String): ArrayList<String> {
        let res = lib.search(querys: query)
        return res
    }
    func update(data: Array<String>): Unit {
        for (i in 0..data.size) {
            lib.update(i.toString(), data[i])
        }
    }
    func remove(data: Array<Content>): Unit {
        for (i in 0..data.size) {
            lib.remove(i.toString())
        }
    }
}
