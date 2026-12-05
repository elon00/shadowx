import LeanVerify.Transitions
namespace LeanVerify
def shadowxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= shadowxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
