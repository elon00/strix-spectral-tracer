import LeanVerify.Transitions
namespace LeanVerify
def strix_spectral_tracerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= strix_spectral_tracerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
