import LeanVerify.Transitions
namespace LeanVerify
def transxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= transxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
