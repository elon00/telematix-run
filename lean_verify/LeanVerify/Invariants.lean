import LeanVerify.Transitions
namespace LeanVerify
def telematix_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= telematix_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
