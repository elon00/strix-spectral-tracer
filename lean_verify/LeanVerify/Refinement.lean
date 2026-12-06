import LeanVerify.Correctness
namespace LeanVerify
def strix_spectral_tracerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (strix_spectral_tracerMint strix_spectral_tracerInit 2 (2 * strix_spectral_tracerUnitCostWei)).isSome = true := by decide
example : strix_spectral_tracerMint { strix_spectral_tracerInit with locked := 2 } 1 strix_spectral_tracerUnitCostWei = none := by decide
example : strix_spectral_tracerAcceptOwner strix_spectral_tracerInit 0 = none := by decide
end LeanVerify
