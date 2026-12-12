# k-id-entropy

K 语言的系统熵源库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

调用标准库系统随机字节源，失败不修改目标。独立提供固定种子的复现序列，仅供测试。

## 使用

```k
import id_entropy from "kense-labs/k-id-entropy@main";
```

[实际接口](id_entropy.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为目标 32 字节，长度 −1 至 33，核对越界和未请求后缀。不证明熵质量。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
