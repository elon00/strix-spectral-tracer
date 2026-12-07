import LeanVerify.Security
namespace LeanVerify
theorem strix_spectral_tracer_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : strix_spectral_tracerMint st amt val = some st') :
    st'.totalSupply <= strix_spectral_tracerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold strix_spectral_tracerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem strix_spectral_tracer_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : strix_spectral_tracerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold strix_spectral_tracerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
