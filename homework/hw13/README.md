# HW13 - 用 AI 和 minilib 學習 Lean 數學證明

- 題目：[ccc115a/_alg #16](https://github.com/ccc115a/_alg/issues/16)
- 參考：[lean-minilib](https://github.com/ccc-lean/lean-minilib/)、[minilib Logic 書](https://ccc-lean.github.io/lean-minilib-books/book/html/Logic.html)
- 本作業使用 AI 協助閱讀 minilib 原始碼與整理說明。

## 我看懂 Lean 證明什麼？

Lean 的核心是 **命題即型別（Propositions as Types）、證明即程式（Proofs as Programs）**：要證明命題 `P`，就是寫出一個型別為 `P` 的項；Lean kernel 能檢查這個項是否正確。

我以 minilib 的 `Logic.lean` 為例理解：

- `em : p ∨ ¬ p` 是 Logic 層唯一公理（排中律），其他定理由它推導。
- `¬ p` 其實是 `p → False`：拿到 `p` 的證明就會推出矛盾。
- `by_contra` 用 `em p` 分成 `p` 或 `¬ p` 兩種情況；若得到 `¬ p`，再用假設 `¬ p → False` 產生矛盾，完成反證。

```lean
axiom em (p : Prop) : p ∨ ¬ p

theorem by_contra {p : Prop} (h : ¬ p → False) : p := by
  cases em p with
  | inl hp => exact hp
  | inr hnp => exact absurd hnp h
```

## 為何那樣就算證明完畢？

因為證明不是靠文字說服，而是被機器驗證：

1. **型別檢查通過**：證明項的型別必須完全符合目標命題。
2. **沒有漏洞**：不能用 `sorry` 略過未完成的部分。
3. **公理透明**：可用 `#print axioms Minilib.by_contra` 檢查定理依賴哪些公理；minilib 也用 CI 稽核公理與 `sorry`。

所以當一個 Lean 定理編譯通過、沒有 `sorry`、且依賴的公理可接受時，就代表已構造出合法證明，算證明完畢。
