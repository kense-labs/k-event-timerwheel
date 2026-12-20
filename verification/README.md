# 有限域契约验证

- 实现提交 `072ed47c048675c8cd54d8773924c3ed27add82d`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为分层时间轮定时器引擎，按节拍推进当前时钟并触发所有到期且未撤销的定时项，禁止倒退节拍。
- [独立判据及枚举](model.k) 生成 14 个观察值，期望为真的有 10 个，为假的有 4 个。
- 输入边界为推进步长 -1..5 与 3 个定时器截止节拍/撤销态共 48 组时间轮推进校验。
- 契约文件 SHA-256 为 `6b323c74a792543cf5a2f177cf402c81279fd8c89c081acab3ec47ce2bc87305`。

## 结果

```text
states: 27 generated, 14 distinct, 0 left on queue, depth 2
actions (times enabled): Done=13 Evaluate=13
VERDICT: PASS
states: 29 generated, 15 distinct, 0 left on queue, depth 2
actions (times enabled): Done=14 Evaluate=14
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `        if tw.active[i] == 1 && tw.deadlines[i] <= tw.now {` 改为 `        if tw.active[i] == 1 && tw.deadlines[i] < tw.now {` 后，第 3 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
