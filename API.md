# 摘要重叠度接口草案

建议导入名为 `language_rouge`。以下为讨论用伪签名，未承诺 K ABI。

```text
compare_summary(input, options) -> Result
rouge_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 语料与语言配置，首个夹具使用「为摘要重叠度构造最小有效语料与语言配置，调用 compare_summary。对照组覆盖中英混合文本、空白和未知符号」 |
| 成功 | 返回文本片段及标注，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。不可识别字符保留原文位置 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
