import LeanVerify.Transitions
namespace LeanVerify
def partitionx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= partitionx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
