import LeanVerify.Transitions
namespace LeanVerify
def escapex_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= escapex_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
