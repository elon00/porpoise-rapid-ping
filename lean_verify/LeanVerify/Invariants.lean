import LeanVerify.Transitions
namespace LeanVerify
def porpoise_rapid_pingSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= porpoise_rapid_pingMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
