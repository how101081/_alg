# 第 14 週習題 — 用 Lean 重做 Lambda Calculus

課程：演算法（115 學年上學期）
學生：楊丞皓（學號 06）
題目：[第14週習題-請用 lean 做一個專案](https://github.com/ccc115a/_alg/issues/17)

本專案選擇「重做 Lambda Calculus」，用 **Lean 4** 直接以 `fun x => ...`
（λ 語法）實作 lambda calculus，而不是寫一個直譯器。

## 核心想法

Lean 本身就是 lambda calculus 的宿主語言。一個 term 只有三種構造：

| lambda calculus | Lean 語法 |
|---|---|
| 變數 `x` | `x` |
| 抽象 `λx.body` | `fun x => body` |
| 應用 `f a` | `f a` |

因此 Lean 的 reduction 就是 β-reduction，而 `rfl` 就是
「反覆 β-reduction 到相同形式」的定義性相等證明。

## 專案結構

```
hw14/
├── lakefile.toml              # Lake 專案設定
├── lean-toolchain             # Lean 4.36.0
├── LambdaCalculus.lean        # 進入點，import 所有模組
├── LambdaCalculus/
│   ├── Basic.lean             # 組合子 I / K / S / B / C / W
│   ├── ChurchBool.lean        # Church Booleans（true/false/not/and/or）
│   ├── ChurchNat.lean         # Church Numerals（0–8/succ/add/mul/pow/pred）
│   ├── ChurchPair.lean        # Church Pairs（pair/fst/snd/swap）
│   └── Recursion.lean         # 遞迴、Y 組合子與 partial
└── README.md
```

## 內容

1. **組合子**：I、K、S、B、C、W，並用 `rfl` 證明其 β-reduction 行為。
2. **Church Booleans**：true / false / cif / not / and / or，用 `rfl` 證明真值表。
3. **Church Numerals**：0–8、succ / add / mul，以及需要多型的 pow / pred。
4. **Church Pairs**：pair / fst / snd / swap，並證明 `fst (pair a b) = a`。
5. **遞迴與 Y 組合子**：有型系統中 `x x` 不合法，因此用 `partial` 表達遞迴，
   並用 `Nat.rec` 版本對照「保證停機」的寫法。

## 執行

需要 [Lean 4](https://leanprover.github.io/)（`elan` / `lake`）。

```bash
lake build          # 編譯並印出所有 #eval 結果
# 或直接跑單一檔案
lean LambdaCalculus.lean
```

## 重點觀察

- Church encoding 的數字與布林都是**函數**，不是資料。
- 有型 lambda calculus 裡 `x x`（自我套用）不合法，所以 Y 組合子無法直接寫，
  必須改用 `partial` 或 `Nat.rec` 之類的遞迴原則。
- 經典無型寫法（如 `pow m n = n m`、`and = λp q. p q p`）在 Lean 這種
  有型且 predicative 的系統中需要調整型別，本專案有示範。
