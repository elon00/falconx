import LeanVerify.Transitions
namespace LeanVerify
def falconxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= falconxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
