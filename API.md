# 系统熵源接口草案

建议导入名为 `id_entropy`。以下为讨论用伪签名，未承诺 K ABI。

```text
fill_random(input, options) -> Result
entropy_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 标识参数与数据源，首个夹具使用「为系统熵源构造最小有效标识参数与数据源，调用 fill_random。对照组覆盖固定输入和两种数据长度」 |
| 成功 | 返回标识或采样结果，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。熵源或输入不足时不返回伪造结果 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |

## v0.3.0 新增接口

- `random_u64(out: u64&) -> bool` / `random_u32(out: u32&) -> bool`: 从系统熵源读取随机无符号整数。
- `random_range(bound: u64, out: u64&) -> bool`: 使用拒绝采样生成 `[0, bound)` 均匀随机整数。
- `fill_hex(out: u8[>..]&, byte_count: i64) -> bool`: 追加 `byte_count * 2` 字节的小写十六进制随机文本。
- `xor_mix(dst: u8[:], src: const u8[:]) -> bool`: 等长字节切片异或混合。
