import FlexSearch from '@ohos/flexsearch';

const lib = new FlexSearch.Index({
  encode: str => new Array(str.toLowerCase()),
  tokenize: "strict",
  resolution: 1,
  optimize: false,
  context: {
    depth: 1,
    bidirectional: false,
    resolution: 1
  }
})

const suite = lib

export default suite