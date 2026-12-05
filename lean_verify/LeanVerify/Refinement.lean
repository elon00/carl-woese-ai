import LeanVerify.Correctness
namespace LeanVerify
def carl_woese_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (carl_woese_aiDisburse carl_woese_aiInitReserve 7 200).isSome = true := by decide
example : carl_woese_aiDisburse carl_woese_aiInitReserve 9 200 = none := by decide
example : carl_woese_aiDisburse carl_woese_aiInitReserve 7 600 = none := by decide
end LeanVerify
