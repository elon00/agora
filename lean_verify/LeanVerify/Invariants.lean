import LeanVerify.Transitions
namespace LeanVerify
def agoraSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= agoraMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
