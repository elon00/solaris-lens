import LeanVerify.Transitions
namespace LeanVerify
def solaris_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= solaris_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
