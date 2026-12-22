# 有限域契约验证

- 实现提交 `2b83977a2cba4c3618391f67efab1e4c7c1ee799`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为双字补偿求和引擎，按基数 1,000,000 将每步误差补偿进位至高位累加器(hi, lo)，消除大数吃小数并验证顺序无关性。
- [独立判据及枚举](model.k) 生成 16 个观察值，期望为真的有 14 个，为假的有 2 个。
- 输入边界为空序列、单元素与多元素正负大/小混合序列，验证空序列拒绝、正反向求和完全一致与精确重组值。
- 契约文件 SHA-256 为 `2edd2296a1ba5de5e433e8a3433be2361611d5d91f106224b4071087ea555956`。

## 结果

```text
states: 31 generated, 16 distinct, 0 left on queue, depth 2
actions (times enabled): Done=15 Evaluate=15
VERDICT: PASS
states: 33 generated, 17 distinct, 0 left on queue, depth 2
actions (times enabled): Done=16 Evaluate=16
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if vals.len == 0 { return 1; }
    var hi: i64 = 0;` 改为 `    if vals.len <= 1 { return 1; }
    var hi: i64 = 0;` 后，第 2 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
