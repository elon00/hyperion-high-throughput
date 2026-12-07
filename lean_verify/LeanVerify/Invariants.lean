import LeanVerify.Transitions
namespace LeanVerify
def hyperion_high_throughputSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hyperion_high_throughputMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
