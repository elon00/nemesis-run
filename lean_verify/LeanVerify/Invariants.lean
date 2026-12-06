import LeanVerify.Transitions
namespace LeanVerify
def nemesis_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= nemesis_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
