import LeanVerify.Transitions
namespace LeanVerify
def solving_dwave_ipynbSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= solving_dwave_ipynbMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
