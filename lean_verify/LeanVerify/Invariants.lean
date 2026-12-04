import LeanVerify.Transitions
namespace LeanVerify
def hybridxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hybridxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
