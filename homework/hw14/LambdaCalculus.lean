import LambdaCalculus.Basic
import LambdaCalculus.ChurchBool
import LambdaCalculus.ChurchNat
import LambdaCalculus.ChurchPair
import LambdaCalculus.Recursion

/-!
# Lambda Calculus in Lean

這個專案**不是**一個 lambda calculus 直譯器，而是直接用 Lean 本身的
`fun x => ...`（λ 語法）把 lambda calculus 重做一遍。

一個 lambda term 只有三種構造：

* 變數：`x`
* 抽象（abstraction）：`fun x => body`（即 λx.body）
* 應用（application）：`f a`

Lean 就是 lambda calculus 的宿主語言，因此 Lean 的 reduction 就是
β-reduction，`rfl` 就是「反覆規約到相同形式」的定義性相等證明。

模組對應：

* `LambdaCalculus.Basic`      — 組合子 I / K / S / B / C / W
* `LambdaCalculus.ChurchBool` — Church Booleans
* `LambdaCalculus.ChurchNat`  — Church Numerals
* `LambdaCalculus.ChurchPair` — Church Pairs
* `LambdaCalculus.Recursion`  — 遞迴、Y 組合子與 `partial`

執行：`lake build`
-/
