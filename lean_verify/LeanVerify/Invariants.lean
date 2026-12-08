import LeanVerify.Transitions
namespace LeanVerify
def ethmumbai_governance_timelock_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ethmumbai_governance_timelock_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
