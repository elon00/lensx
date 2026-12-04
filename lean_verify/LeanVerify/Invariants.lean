import LeanVerify.Transitions
namespace LeanVerify
def lensxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= lensxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
