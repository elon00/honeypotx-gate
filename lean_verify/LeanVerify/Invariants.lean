import LeanVerify.Transitions
namespace LeanVerify
def honeypotx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= honeypotx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
