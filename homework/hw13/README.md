# HW13 - 用 AI 和 minilib 學習 Lean 數學證明

- 題目：[ccc115a/_alg #16](https://github.com/ccc115a/_alg/issues/16)
- 參考：[lean-minilib](https://github.com/ccc-lean/lean-minilib/)、[minilib Logic 書](https://ccc-lean.github.io/lean-minilib-books/book/html/Logic.html)
- 這份作業是我看 minilib 程式碼後，用 AI 協助整理的。

## 我看懂 Lean 在證明什麼？

我覺得 Lean 最不一樣的地方是：**證明不是寫一段文字說服人，而是寫出一個能通過型別檢查的程式**。

可以簡單這樣理解：

- **命題 = 型別**：像 `P` 這種命題，在 Lean 裡就是一個型別。
- **證明 = 程式/項**：只要你能做出一個型別是 `P` 的東西，就代表你真的證明了 `P`。

我主要看 minilib 的 `Logic.lean`。裡面有一條公理是排中律 `em`，意思是任何命題 `p`，不是 `p` 成立，就是 `¬ p` 成立。另外 `¬ p` 其實就是 `p → False`，也就是「如果拿到 `p`，就會推出矛盾」。

下面這個 `by_contra`（反證法）我覺得很好懂：

```lean
axiom em (p : Prop) : p ∨ ¬ p

theorem by_contra {p : Prop} (h : ¬ p → False) : p := by
  cases em p with
  | inl hp => exact hp
  | inr hnp => exact absurd hnp h
```

意思很直白：先用 `em p` 把情況分成 `p` 或 `¬ p`。

- 如果是 `p`，那直接完成。
- 如果是 `¬ p`，但我們又有 `¬ p → False`，就會矛盾，所以反過來推出 `p`。

## 為什麼這樣就算證明完畢？

因為 Lean 不是看你寫得像不像證明，而是看你有沒有真的把證明「做出來」。

1. **型別檢查有過**：證明的型別要剛好對上要證的命題。
2. **不能偷懶留洞**：不能用 `sorry` 跳過，不然不算真的證完。
3. **公理有交代清楚**：可以用 `#print axioms ...` 看定理用了哪些公理，minilib 也會用 CI 檢查有沒有亂用公理或 `sorry`。

所以只要 Lean kernel 檢查通過、沒有 `sorry`、用到的公理也能接受，就可以說這個證明真的完成了。
