# 有限域契约验证

- 实现提交 `86c860ecdc6fccbd28f451260caa15ad690d72b5`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为调用标准库系统随机字节源，失败不修改目标。独立提供固定种子的复现序列，仅供测试。
- [独立判据及枚举](model.k) 生成 35 个观察值，期望为真的有 33 个，为假的有 2 个。
- 输入边界为目标 32 字节，长度 −1 至 33，核对越界和未请求后缀。不证明熵质量。
- 契约文件 SHA-256 为 `f3a03cf6e0b5941a831021a08cd8112866f7e01f9cbbeb347a37ae86b91570ac`。

## 结果

```text
states: 69 generated, 35 distinct, 0 left on queue, depth 2
actions (times enabled): Done=34 Evaluate=34
VERDICT: PASS
states: 71 generated, 36 distinct, 0 left on queue, depth 2
actions (times enabled): Done=35 Evaluate=35
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `fn entropy_diagnostic(size: i64, count: i64) -> const u8[:] { if count < 0 || count > size { return "invalid length"; } return ""; }` 改为 `fn entropy_diagnostic(size: i64, count: i64) -> const u8[:] { if count < 0 || count >= size { return "invalid length"; } return ""; }` 后，第 33 号观察值出现反例。预期 1，实际 0，后置条件 1。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
