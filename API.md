# 参数来源追踪接口草案

建议导入名为 `cli_config`。以下为讨论用伪签名，未承诺 K ABI。

```text
locate_option(input, options) -> Result
config_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 参数及终端能力，首个夹具使用「为参数来源追踪构造最小有效参数及终端能力，调用 locate_option。对照组覆盖空参数、空格参数与非交互管道」 |
| 成功 | 返回命令结果或终端内容，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。无效输入返回确定的退出状态 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
