# 有限域契约验证

- 实现提交 `82fffc8e4e836440876118ac64db9e0dfde74833`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为火焰图折叠栈聚合器，合并相同调用栈 ID 的采样权重并识别最热点栈，拒绝空样本或非正权重。
- [独立判据及枚举](model.k) 生成 12 个观察值，期望为真的有 8 个，为假的有 4 个。
- 输入边界为栈 ID 与采样权重组合（含重复合并与非法权重）共 32 组火焰图折叠验证。
- 契约文件 SHA-256 为 `de0f819085b3b673391c0493892ce90eb6c276707637ffeda2a911300b5a963a`。

## 结果

```text
states: 23 generated, 12 distinct, 0 left on queue, depth 2
actions (times enabled): Done=11 Evaluate=11
VERDICT: PASS
states: 25 generated, 13 distinct, 0 left on queue, depth 2
actions (times enabled): Done=12 Evaluate=12
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `        if found >= 0 { uniq_w[found] += w; }` 改为 `        if found >= 0 { uniq_w[found] = w; }` 后，第 2 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
