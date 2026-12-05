import LeanVerify.Invariants
namespace LeanVerify
theorem alain_aspect_ai_curve_price_nonzero (supply : Nat) :
    alain_aspect_aiCurvePrice supply > 0 := by
  unfold alain_aspect_aiCurvePrice alain_aspect_aiInitialPrice
  omega

theorem alain_aspect_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : alain_aspect_aiDisburse st caller amt = none := by
  simp [alain_aspect_aiDisburse, hAuth]

theorem alain_aspect_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : alain_aspect_aiDisburse st caller amt = none := by
  unfold alain_aspect_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
