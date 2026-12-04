import LeanVerify.Transitions
namespace LeanVerify
def radiantSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= radiantMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
