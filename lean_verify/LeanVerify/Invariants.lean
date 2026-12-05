import LeanVerify.Transitions
namespace LeanVerify
def chronos_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= chronos_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
