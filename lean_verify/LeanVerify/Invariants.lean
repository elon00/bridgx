import LeanVerify.Transitions
namespace LeanVerify
def bridgxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bridgxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
