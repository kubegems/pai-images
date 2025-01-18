# 数据集增强

## Config

```json
{
  "dataset": "", // 数据集名称，如果一个数据集下有多个数据集时使用，可为空
  "wordSwapPercent": 0.1, // 词替换概率（0-1）
  "transformationsPerExample": 3, // 每个样本生成的增强样本数
  "output": "", // 输出目录，如果为空则自动创建
  "model": "" // 用于生成增强样本的模型，留空则表示不使用模型，模型只能为 `FillMask` 类型
}
```
