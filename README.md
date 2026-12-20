# k-text-split

K0032 · 多分隔符切词 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

将分隔符集合中的每个 Unicode 标量单独作为分隔符，返回原文字节半开区间，可保留空段。输入错误返回起始字节，空集合返回 -2，集合错误位置 i 返回 -3-i。失败不追加。不支持多字符序列或正规表达式。

## 架构与安装

根门面 [`text_split.k`](text_split.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import text_split;`：

```sh
k add kense-labs/k-text-split --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](text_split.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：4 种左字段、5 种右字段、4 种分隔符及两种空段策略，独立计算区间和数量，核对失败偏移和输出保留。端到端另测连续和混合分隔符、截断、空文本及重放。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
