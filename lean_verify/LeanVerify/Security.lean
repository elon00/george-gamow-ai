import LeanVerify.Invariants
namespace LeanVerify
theorem george_gamow_ai_curve_price_nonzero (supply : Nat) :
    george_gamow_aiCurvePrice supply > 0 := by
  unfold george_gamow_aiCurvePrice george_gamow_aiInitialPrice
  omega

theorem george_gamow_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : george_gamow_aiDisburse st caller amt = none := by
  simp [george_gamow_aiDisburse, hAuth]

theorem george_gamow_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : george_gamow_aiDisburse st caller amt = none := by
  unfold george_gamow_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
