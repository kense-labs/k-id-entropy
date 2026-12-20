# k-id-entropy

K0182 · 系统熵源 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

调用标准库系统随机字节源，失败不修改目标。独立提供固定种子的复现序列，仅供测试。

## 架构与安装

公开接口与实现位于 [`id_entropy.k`](id_entropy.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import id_entropy;`：

```sh
k add kense-labs/k-id-entropy --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](id_entropy.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：目标 32 字节，长度 −1 至 33，核对越界和未请求后缀。不证明熵质量。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
