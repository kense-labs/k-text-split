# 有限域契约验证

- 实现提交 `ab2b2e8f092f72280349a9bda2a9dfd957cccbf6`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为将分隔符集合中的每个 Unicode 标量单独作为分隔符，返回原文字节半开区间，可保留空段。输入错误返回起始字节，空集合返回 -2，集合错误位置 i 返回 -3-i。失败不追加。不支持多字符序列或正规表达式。
- [独立判据及枚举](model.k) 生成 160 个观察值，期望为真的有 96 个，为假的有 64 个。
- 输入边界为4 种左字段、5 种右字段、4 种分隔符及两种空段策略，独立计算区间和数量，核对失败偏移和输出保留。端到端另测连续和混合分隔符、截断、空文本及重放。
- 契约文件 SHA-256 为 `7fd7e7fb0f67a587fdb1f027c9bd1b2c1803f52ff1abed24209f5673949e9d1f`。

## 结果

```text
states: 319 generated, 160 distinct, 0 left on queue, depth 2
actions (times enabled): Done=159 Evaluate=159
VERDICT: PASS
states: 321 generated, 161 distinct, 0 left on queue, depth 2
actions (times enabled): Done=160 Evaluate=160
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `start < pos` 改为 `start <= pos` 后，第 0 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
