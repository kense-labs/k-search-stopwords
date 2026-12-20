# 有限域契约验证

- 实现提交 `d9bb3cada6baee87643208e9c2826dd0b5fe1123`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为检索停用词过滤器，拆分空格分词并过滤常见英文停用词(the/and/of/in/to/a/is)，统计保留与移除词数。
- [独立判据及枚举](model.k) 生成 10 个观察值，期望为真的有 9 个，为假的有 1 个。
- 输入边界为12 组含普通词、停用词、全停用词、空串与多空格输入文本。
- 契约文件 SHA-256 为 `d4e07c5b025169f612bc1198713bd529d1fd49876194daf38220dc127d7c5c5a`。

## 结果

```text
states: 19 generated, 10 distinct, 0 left on queue, depth 2
actions (times enabled): Done=9 Evaluate=9
VERDICT: PASS
states: 21 generated, 11 distinct, 0 left on queue, depth 2
actions (times enabled): Done=10 Evaluate=10
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `                if search_stopwords_core::is_stopword(tok) {` 改为 `                if !search_stopwords_core::is_stopword(tok) {` 后，第 1 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
