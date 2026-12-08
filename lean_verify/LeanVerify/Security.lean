import LeanVerify.Invariants
namespace LeanVerify
theorem ethmumbai_governance_timelock_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ethmumbai_governance_timelock_aiMint st amt val = none := by
  simp [ethmumbai_governance_timelock_aiMint, hLock]

theorem ethmumbai_governance_timelock_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ethmumbai_governance_timelock_aiUnitCostWei) : ethmumbai_governance_timelock_aiMint st amt val = none := by
  unfold ethmumbai_governance_timelock_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem ethmumbai_governance_timelock_ai_zero_owner_rejected (st : ContractState) :
    ethmumbai_governance_timelock_aiAcceptOwner st 0 = none := by
  simp [ethmumbai_governance_timelock_aiAcceptOwner]
end LeanVerify
