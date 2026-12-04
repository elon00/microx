import LeanVerify.Transitions
namespace LeanVerify
def microxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= microxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
