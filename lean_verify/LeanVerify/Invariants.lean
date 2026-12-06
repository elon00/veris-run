import LeanVerify.Transitions
namespace LeanVerify
def veris_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= veris_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
