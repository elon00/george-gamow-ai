import LeanVerify.Transitions
namespace LeanVerify
def george_gamow_aiCurvePrice (supply : Nat) : Nat :=
  george_gamow_aiInitialPrice + george_gamow_aiSlope * supply
end LeanVerify
