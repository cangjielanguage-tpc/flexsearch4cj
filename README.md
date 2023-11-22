<div align="center">
<h1>flexSearch4cj</h1>
</div>

<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v0.0.1-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/build-pass-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v0.45.2-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjcov-97.2%25-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/project-open-brightgreen" style="display: inline-block;" />
</p>

## 介绍

本项目基于开源鸿蒙库 https://gitee.com/openharmony-tpc/flexsearch-ohos

FlexSearch 是一个快速、零依赖的全文搜索库。 在原始搜索速度方面，FlexSearch 优于每一个搜索库， 并提供灵活的搜索功能，如多字段搜索，语音转换或部分匹配。根据使用的选项，它还提供最高内存效率的索引。 FlexSearch 引入了一种新的评分算法，称为“上下文索引”，基于预先评分的词典字典体系结构，与其他库相比，实际执行的查询速度有大幅度提高。 FlexSearch 还为您提供非阻塞异步处理模型，以通过专用平衡线程并行地对索引执行任何更新或查询。

### 特性

- 🚀 支持多种语系编码场景
- 🚀 支持配置多种初始化选项
- 🚀 支持 Index 索引、WorkerIndex 索引、Document 多字段索引搜索

### 源码目录

```shell
├── doc
│   ├── assets
│   ├── feature_api.md
├── src                         库源码目录
│   ├── lang                    内置语言和字符集处理目录
│       ├── arabic              阿拉伯字符集处理目录
│           ├── default.cj      
│       ├── cjk                 中日韩字符集处理目录
│           ├── default.cj
│       ├── cyrillic            西里尔字符集处理目录
│           ├── default.cj
│       ├── latin               拉丁字符集处理目录
│           ├── advanced.cj
│           ├── balance.cj
│           ├── default.cj
│           ├── extra.cj
│           ├── simple.cj
│       ├── at.cj               奥地利语言处理
│       ├── de.cj               德国语言处理
│       ├── en.cj               英国语言处理
│       ├── us.cj               美国语言处理
│   ├── common.cj               通用工具函数
│   ├── global.cj               全局配置
│   ├── intersect.cj            SearchOptions中suggest的处理逻辑
│   ├── lang.cj                 语言处理的公共函数
│   ├── preset.cj               Index中preset构造配置项的处理逻辑
│   ├── serialize.cj            序列化处理逻辑，如导入和导出
│   ├── type.cj                 类型注释
└── test   
    ├── doc
    ├── FUZZ
    ├── HLT
    ├── LLT
├── CHANGELOG.md
├── gitee_gate.cfg
├── LICENSE
├── module.json
├── README.md
├── README.OpenSource
```

- `DOC` 存放本库使用文档
- `src` 是库源码目录
- `test` 是存放测试用例的文件夹，含有 DOC 功能示例、FUZZ 测试用例、HLT 测试用例、LLT 自测用例

### 接口说明

主要是核心类和成员函数说明,详情见 [API](./doc/feature_api.md)

## <img alt="" src="./doc/assets/readme-icon-compile.png" style="display: inline-block;" width=3%/> 使用说明

### 编译构建

#### linux环境编译

编译描述和具体shell命令

```shell
cjpm build
```

#### Windows环境编译

编译描述和具体cmd命令

```cmd
cjpm build
```

### 执行用例
编译用例并执行，步骤如下：

#### 1. 进入 test/ 目录下创建 tmp 文件夹，然后编译测试用例
```shell
cd test/
mkdir tmp
cjc -O2 --import-path xxxxx/build/release -L xxxxx/build/release/flexsearch4cj -l flexsearch4cj_flexsearch4cj test/LLT/test_latin01.cj -o test/tmp/test_latin01.cj.out --test
```

##### 1.1 具体说明

- cjc命令, -O2表示开启优化
```shell
cjc -O2
```
- --import-path 导入 flexsearch4cj 库编译出来的库文件地址, 注意地址最后有".."
- xxx 代表自己的工作目录，应替换成自己的实际工作目录
- -L 导入库文件的完整路径
- 导入多个库,每个库都需要--import-path和 -L

```shell
--import-path xxxxx/build/release -L xxxxx/build/release/flexsearch4cj -l flexsearch4cj_flexsearch4cj
```
- -l 要导入的具体的包, 用"库名_包名",一般库文件生成时是"lib库名_包名.后缀"的格式
- 导入一个库中有多个包时,用多个 -l

- 测试用例的完整路径和用例中引入文件的完整路径
- -o 用例编译后输出的位置和名称, .out结尾, 一般使用"用例名称.out"
- --test 用例编译命令结尾
```shell
test/LLT/test_latin01.cj -o test/tmp/test_latin01.cj.out --test
```

#### 2. 把编译好的文件复制到 .out 文件下(test/tmp/) 
- 把build/release/flexsearch4cj 目录中的文件都复制到 .out 文件位置(test/tmp/ 中)

#### 3. 进入到.out文件位置，执行用例
- 进入到.out文件位置执行用例
```shell
cd test/tmp
```
- windows系统打开cmd,输入.out文件完整名称即可执行
```shell
test_latin01.cj.out
```
- Linux系统使用 ./.out文件完整名称
```shell
./test_latin01.cj.out
```

### 功能示例

### 搜索功能示例

注意：用例需放入 `test/LLT` 下，执行步骤是: 本项目编译运行方式

## 开源协议

Apache License 2.0

## <img alt="" src="./doc/assets/readme-icon-contribute.png" style="display: inline-block;" width=3%/> 参与贡献

欢迎给我们提交 PR，欢迎给我们提交 issue，欢迎参与任何形式的贡献。
