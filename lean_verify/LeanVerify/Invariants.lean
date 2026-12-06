import LeanVerify.Transitions
namespace LeanVerify
def wilhelm_rontgen_aiCurvePrice (supply : Nat) : Nat :=
  wilhelm_rontgen_aiInitialPrice + wilhelm_rontgen_aiSlope * supply
end LeanVerify
