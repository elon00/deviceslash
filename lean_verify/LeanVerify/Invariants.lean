import LeanVerify.Transitions
namespace LeanVerify
def deviceslashSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= deviceslashMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
