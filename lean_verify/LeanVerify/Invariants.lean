import LeanVerify.Transitions
namespace LeanVerify
def ipfsx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ipfsx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
