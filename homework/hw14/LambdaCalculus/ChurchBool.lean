import LambdaCalculus.Basic

/-!
# 2. Church Booleans：用函數編碼真假

在無型 lambda calculus 中，布林值不是原生資料，而是「從兩個候選中
挑一個」的函數：

* true  = λt.λf.t
* false = λt.λf.f

型別 `CB α = α → α → α` 就是「挑選 α」的函數。整個 if / not / and / or
都由這三個構造堆出來。
-/

namespace LambdaCalc.ChurchBool

/-- Church 布林的型別：從兩個 α 候選中挑一個 -/
abbrev CB (α : Type) := α → α → α

/-- true = λt.λf.t -/
def ctrue {α : Type} : CB α := fun t _ => t

/-- false = λt.λf.f -/
def cfalse {α : Type} : CB α := fun _ f => f

/-- if b then t else f，就是 b t f -/
def cif {α : Type} (b : CB α) (t f : α) : α := b t f

/-- not = λp.λt.λf. p f t：把兩個候選交換 -/
def cnot {α : Type} (p : CB (CB α)) : CB α := p cfalse ctrue

/-- and = λp.λq.λt.λf. p (q t f) f -/
def cand {α : Type} (p : CB (CB α)) (q : CB α) : CB α := p q cfalse

/-- or = λp.λq.λt.λf. p t (q t f) -/
def cor {α : Type} (p : CB (CB α)) (q : CB α) : CB α := p ctrue q

/-! ## 用 `rfl` 證明真值表 -/

example : cif (α := String) ctrue "yes" "no" = "yes" := rfl
example : cif (α := String) cfalse "yes" "no" = "no" := rfl

example : cif (α := String) (cnot ctrue) "yes" "no" = "no" := rfl
example : cif (α := String) (cnot cfalse) "yes" "no" = "yes" := rfl

example : cif (α := String) (cand ctrue ctrue) "yes" "no" = "yes" := rfl
example : cif (α := String) (cand ctrue cfalse) "yes" "no" = "no" := rfl
example : cif (α := String) (cand cfalse ctrue) "yes" "no" = "no" := rfl
example : cif (α := String) (cand cfalse cfalse) "yes" "no" = "no" := rfl

example : cif (α := String) (cor ctrue ctrue) "yes" "no" = "yes" := rfl
example : cif (α := String) (cor ctrue cfalse) "yes" "no" = "yes" := rfl
example : cif (α := String) (cor cfalse ctrue) "yes" "no" = "yes" := rfl
example : cif (α := String) (cor cfalse cfalse) "yes" "no" = "no" := rfl

/-! ## 把 Church boolean 實際套用到字串上觀察 -/

#eval IO.println s!"if true  then yes else no = {cif ctrue "yes" "no"}"
#eval IO.println s!"if false then yes else no = {cif cfalse "yes" "no"}"
#eval IO.println s!"not true  = {cif (cnot ctrue) "yes" "no"}"
#eval IO.println s!"not false = {cif (cnot cfalse) "yes" "no"}"
#eval IO.println s!"true  && true  = {cif (cand ctrue ctrue) "yes" "no"}"
#eval IO.println s!"true  && false = {cif (cand ctrue cfalse) "yes" "no"}"
#eval IO.println s!"false || true  = {cif (cor cfalse ctrue) "yes" "no"}"
#eval IO.println s!"false || false = {cif (cor cfalse cfalse) "yes" "no"}"

end LambdaCalc.ChurchBool
