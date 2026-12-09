/-!
# 5. 遞迴與 Y 組合子：有型 vs 無型 lambda calculus

無型 lambda calculus 用 Y 組合子製造遞迴：

    Y = λf. (λx. f (x x)) (λx. f (x x))

但在 Lean 這種**有型別**的系統中，`x x`（自我套用）會造成型別循環，
所以不能直接寫出 Y。Lean 改用 `partial` 來表達「可能不停機的一般遞迴」，
這正是有型 lambda calculus 與無型 lambda calculus 最大的差別。
-/

namespace LambdaCalc.Recursion

/-- 用 Lean 原生遞迴寫階乘（Y 組合子能達到的效果） -/
partial def fact (n : Nat) : Nat :=
  if n == 0 then 1 else n * fact (n - 1)

/-- 費氏數列 -/
partial def fib (n : Nat) : Nat :=
  if n < 2 then n else fib (n - 1) + fib (n - 2)

/-- 歐幾里得 GCD -/
partial def gcd (a b : Nat) : Nat :=
  if b == 0 then a else gcd b (a % b)

/-- 用 Lean 的 `Nat.rec` 寫出「保證停機」的階乘（非 partial） -/
def factTotal (n : Nat) : Nat :=
  Nat.rec 1 (fun k acc => (k + 1) * acc) n

/-- `factTotal` 是可定義性計算的，直接用 `rfl` 檢查小案例 -/
example : factTotal 0 = 1 := rfl
example : factTotal 3 = 6 := rfl
example : factTotal 5 = 120 := rfl

#eval IO.println s!"fact 5        = {fact 5}"
#eval IO.println s!"fact 10       = {fact 10}"
#eval IO.println s!"fib 10        = {fib 10}"
#eval IO.println s!"gcd 48 18     = {gcd 48 18}"
#eval IO.println s!"factTotal 6   = {factTotal 6}"

end LambdaCalc.Recursion
