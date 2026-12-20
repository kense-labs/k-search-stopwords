# k-search-stopwords

K0709 · 停用词处理 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

检索停用词过滤器，拆分空格分词并过滤常见英文停用词(the/and/of/in/to/a/is)，统计保留与移除词数。

## 架构与安装

根门面 [`search_stopwords.k`](search_stopwords.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import search_stopwords;`：

```sh
k add kense-labs/k-search-stopwords --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](search_stopwords.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：12 组含普通词、停用词、全停用词、空串与多空格输入文本。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
