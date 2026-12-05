import LeanVerify.Transitions
namespace LeanVerify
def meshgate_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= meshgate_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
