import LeanVerify.Transitions
namespace LeanVerify
def eigenmesh_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= eigenmesh_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
