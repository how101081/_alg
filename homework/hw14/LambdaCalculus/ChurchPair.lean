/-!
# 4. Church Pairs：用函數打包兩個值

一對 (a, b) 可以編碼成「把 a、b 交給某個挑選函數」：

* pair a b = λf. f a b
* fst p    = p (λa.λb. a)
* snd p    = p (λa.λb. b)
-/

namespace LambdaCalc.ChurchPair

/-- Church pair 的型別 -/
abbrev Pr (α : Type) := (α → α → α) → α

/-- pair a b = λf. f a b -/
def pair {α : Type} (a b : α) : Pr α := fun f => f a b

/-- fst = λp. p (λa.λb. a) -/
def fst {α : Type} (p : Pr α) : α := p (fun a _ => a)

/-- snd = λp. p (λa.λb. b) -/
def snd {α : Type} (p : Pr α) : α := p (fun _ b => b)

theorem fst_pair {α : Type} (a b : α) : fst (pair a b) = a := rfl

theorem snd_pair {α : Type} (a b : α) : snd (pair a b) = b := rfl

/-- 用 pair 交換兩個元素 -/
def swap {α : Type} (p : Pr α) : Pr α := pair (snd p) (fst p)

theorem fst_swap {α : Type} (a b : α) : fst (swap (pair a b)) = b := rfl

theorem snd_swap {α : Type} (a b : α) : snd (swap (pair a b)) = a := rfl

#eval IO.println s!"fst (pair \"left\" \"right\") = {fst (pair "left" "right")}"
#eval IO.println s!"snd (pair \"left\" \"right\") = {snd (pair "left" "right")}"
#eval IO.println s!"fst (swap (pair 1 2))        = {fst (swap (pair 1 2))}"
#eval IO.println s!"snd (swap (pair 1 2))        = {snd (swap (pair 1 2))}"

end LambdaCalc.ChurchPair
