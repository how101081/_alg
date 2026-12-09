/-!
# 1. 最基本的組合子（combinators）

組合子就是「沒有自由變數的 lambda term」。它們只用變數、抽象、應用
三種構造寫成，所以完全落在 lambda calculus 之內。

在 Lean 裡，`def I := fun x => x` 就是 λx.x；而 β-reduction 會在
定義性相等（definitional equality）中自動發生，所以下面的定理都能
直接用 `rfl` 證明。
-/

namespace LambdaCalc.Basic

/-- I = λx.x： identity -/
def I {α : Type} : α → α := fun x => x

/-- K = λx.λy.x：回傳第一個參數 -/
def K {α β : Type} : α → β → α := fun x _ => x

/-- S = λx.λy.λz. x z (y z)：把 z 分送給 x 與 y -/
def S {α β γ : Type} : (α → β → γ) → (α → β) → α → γ :=
  fun x y z => x z (y z)

/-- B = λx.λy.λz. x (y z)：函數複合 -/
def B {α β γ : Type} : (β → γ) → (α → β) → α → γ :=
  fun x y z => x (y z)

/-- C = λx.λy.λz. x z y：翻轉前兩個參數 -/
def C {α β γ : Type} : (α → β → γ) → β → α → γ :=
  fun x y z => x z y

/-- W = λx.λy. x y y：把同一個參數複製兩份 -/
def W {α β : Type} : (α → α → β) → α → β :=
  fun x y => x y y

/-! ## β-reduction 的證明（全部是 `rfl`） -/

theorem I_eq {α : Type} (x : α) : I x = x := rfl

theorem K_eq {α β : Type} (x : α) (y : β) : K x y = x := rfl

theorem S_eq {α β γ : Type} (x : α → β → γ) (y : α → β) (z : α) :
    S x y z = x z (y z) := rfl

theorem B_eq {α β γ : Type} (x : β → γ) (y : α → β) (z : α) :
    B x y z = x (y z) := rfl

theorem C_eq {α β γ : Type} (x : α → β → γ) (y : β) (z : α) :
    C x y z = x z y := rfl

theorem W_eq {α β : Type} (x : α → α → β) (y : α) : W x y = x y y := rfl

/-! ## 觀察規約結果 -/

#eval IO.println s!"I 42                = {I 42}"
#eval IO.println s!"K \"left\" \"right\"    = {K "left" "right"}"
#eval IO.println s!"S (· + ·) (· * 2) 10 = {S (fun a b => a + b) (fun a => a * 2) 10}"
#eval IO.println s!"B (· + 1) (· * 2) 10 = {B (fun a => a + 1) (fun a => a * 2) 10}"
#eval IO.println s!"C (· - ·) 3 10     = {C (fun a b => a - b) 3 10}"
#eval IO.println s!"W (· + ·) 7         = {W (fun a b => a + b) 7}"

end LambdaCalc.Basic
