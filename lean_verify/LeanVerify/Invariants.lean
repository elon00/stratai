import LeanVerify.Transitions
namespace LeanVerify
def strataiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= strataiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
