import LeanVerify.Transitions
namespace LeanVerify
def carl_woese_aiCurvePrice (supply : Nat) : Nat :=
  carl_woese_aiInitialPrice + carl_woese_aiSlope * supply
end LeanVerify
