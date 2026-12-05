import LeanVerify.Transitions
namespace LeanVerify
def zenitaiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= zenitaiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
