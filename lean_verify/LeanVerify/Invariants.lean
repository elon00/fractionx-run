import LeanVerify.Transitions
namespace LeanVerify
def fractionx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fractionx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
