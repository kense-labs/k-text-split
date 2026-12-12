# k-text-split

K0032 · 多分隔符切词 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

将分隔符集合中的每个 Unicode 标量单独作为分隔符，返回原文字节半开区间，可保留空段。输入错误返回起始字节，空集合返回 -2，集合错误位置 i 返回 -3-i。失败不追加。不支持多字符序列或正规表达式。

## 使用与验证

在消费项目运行 `k add kense-labs/k-text-split` 和 `k lock`，然后在源码中使用 `import text_split;`。

[实现](text_split.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

4 种左字段、5 种右字段、4 种分隔符及两种空段策略，独立计算区间和数量，核对失败偏移和输出保留。端到端另测连续和混合分隔符、截断、空文本及重放。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
