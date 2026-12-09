import LambdaCalculus.Basic
import LambdaCalculus.ChurchPair

/-!
# 3. Church Numerals：用「套用 f 幾次」編碼自然數

Church numeral 把自然數 n 編碼成「把 f 套用 n 次」的高階函數：

* c₀ = λf.λx. x
* c₁ = λf.λx. f x
* c₂ = λf.λx. f (f x)
* …

重點：數字是**函數**，不是資料。加法、乘法、指數都只是「套用的組合」。
-/

namespace LambdaCalc.ChurchNat

open LambdaCalc.ChurchPair

/-- Church 數字的型別：把 f 套用 n 次 -/
abbrev Ch (α : Type) := (α → α) → α → α

/-- 多型的 Church 數字：可被套用到「另一個型別」上（pow / pred 需要） -/
abbrev PolyCh := {β : Type} → (β → β) → β → β

def c0 {α : Type} : Ch α := fun _ x => x
def c1 {α : Type} : Ch α := fun f x => f x
def c2 {α : Type} : Ch α := fun f x => f (f x)
def c3 {α : Type} : Ch α := fun f x => f (f (f x))
def c4 {α : Type} : Ch α := fun f x => f (f (f (f x)))
def c5 {α : Type} : Ch α := fun f x => f (f (f (f (f x))))
def c6 {α : Type} : Ch α := fun f x => f (f (f (f (f (f x)))))
def c8 {α : Type} : Ch α :=
  fun f x => f (f (f (f (f (f (f (f x)))))))

/-- succ = λn.λf.λx. f (n f x) -/
def succ {α : Type} (n : Ch α) : Ch α := fun f x => f (n f x)

/-- add = λm.λn.λf.λx. m f (n f x) -/
def add {α : Type} (m n : Ch α) : Ch α := fun f x => m f (n f x)

/-- mul = λm.λn.λf. m (n f) -/
def mul {α : Type} (m n : Ch α) : Ch α := fun f => m (n f)

/-- 指數：pow m n = n (mul m) c1，把 n 當成「重複 mul m」 -/
def pow {α : Type} (m : Ch α) (n : PolyCh) : Ch α :=
  n (fun k => mul m k) c1

/-- 前驅：用 pair 迭代 (prev, curr) → (curr, succ curr)，起點 (c0, c0) -/
def pred {α : Type} (n : PolyCh) : Ch α :=
  fun f x =>
    fst (n (fun p => pair (snd p) (succ (snd p))) (pair c0 c0)) f x

/-! ## 用 `rfl` 檢查算術（點開成 `f`、`x` 後比較規約結果） -/

example {α : Type} (f : α → α) (x : α) : succ c1 f x = c2 f x := rfl
example {α : Type} (f : α → α) (x : α) : succ c3 f x = c4 f x := rfl

example {α : Type} (f : α → α) (x : α) : add c2 c3 f x = c5 f x := rfl
example {α : Type} (f : α → α) (x : α) : add c0 c4 f x = c4 f x := rfl

example {α : Type} (f : α → α) (x : α) : mul c2 c3 f x = c6 f x := rfl
example {α : Type} (f : α → α) (x : α) : mul c2 c0 f x = c0 f x := rfl

example {α : Type} (f : α → α) (x : α) : pow c2 c3 f x = c8 f x := rfl

example {α : Type} (f : α → α) (x : α) : pred c3 f x = c2 f x := rfl
example {α : Type} (f : α → α) (x : α) : pred c1 f x = c0 f x := rfl
example {α : Type} (f : α → α) (x : α) : pred c0 f x = c0 f x := rfl

/-! ## 把 Church numeral 套到 `(+1)` 上，觀察真正的整數 -/

#eval IO.println s!"c0 (·+1) 0          = {c0 (· + 1) 0}"
#eval IO.println s!"c3 (·+1) 0          = {c3 (· + 1) 0}"
#eval IO.println s!"succ c3 (·+1) 0     = {succ c3 (· + 1) 0}"
#eval IO.println s!"add c2 c3 (·+1) 0   = {add c2 c3 (· + 1) 0}"
#eval IO.println s!"mul c2 c3 (·+1) 0   = {mul c2 c3 (· + 1) 0}"
#eval IO.println s!"pow c2 c3 (·+1) 0   = {pow c2 c3 (· + 1) 0}"
#eval IO.println s!"pred c3 (·+1) 0     = {pred c3 (· + 1) 0}"
#eval IO.println s!"pred c0 (·+1) 0     = {pred c0 (· + 1) 0}"

end LambdaCalc.ChurchNat
