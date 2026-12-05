import LeanVerify.Invariants
namespace LeanVerify
theorem carl_woese_ai_curve_price_nonzero (supply : Nat) :
    carl_woese_aiCurvePrice supply > 0 := by
  unfold carl_woese_aiCurvePrice carl_woese_aiInitialPrice
  omega

theorem carl_woese_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : carl_woese_aiDisburse st caller amt = none := by
  simp [carl_woese_aiDisburse, hAuth]

theorem carl_woese_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : carl_woese_aiDisburse st caller amt = none := by
  unfold carl_woese_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
