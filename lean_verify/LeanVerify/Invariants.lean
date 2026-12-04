import LeanVerify.Transitions
namespace LeanVerify
def rockxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rockxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
