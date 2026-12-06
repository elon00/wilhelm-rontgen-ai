import LeanVerify.Invariants
namespace LeanVerify
theorem wilhelm_rontgen_ai_curve_price_nonzero (supply : Nat) :
    wilhelm_rontgen_aiCurvePrice supply > 0 := by
  unfold wilhelm_rontgen_aiCurvePrice wilhelm_rontgen_aiInitialPrice
  omega

theorem wilhelm_rontgen_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : wilhelm_rontgen_aiDisburse st caller amt = none := by
  simp [wilhelm_rontgen_aiDisburse, hAuth]

theorem wilhelm_rontgen_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : wilhelm_rontgen_aiDisburse st caller amt = none := by
  unfold wilhelm_rontgen_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
