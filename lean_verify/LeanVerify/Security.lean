import LeanVerify.Invariants
namespace LeanVerify
theorem strix_spectral_tracer_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : strix_spectral_tracerMint st amt val = none := by
  simp [strix_spectral_tracerMint, hLock]

theorem strix_spectral_tracer_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * strix_spectral_tracerUnitCostWei) : strix_spectral_tracerMint st amt val = none := by
  unfold strix_spectral_tracerMint
  simp [Nat.not_le_of_lt hUnder]

theorem strix_spectral_tracer_zero_owner_rejected (st : ContractState) :
    strix_spectral_tracerAcceptOwner st 0 = none := by
  simp [strix_spectral_tracerAcceptOwner]
end LeanVerify
