import LeanVerify.Correctness
namespace LeanVerify
def ethmumbai_governance_timelock_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ethmumbai_governance_timelock_aiMint ethmumbai_governance_timelock_aiInit 2 (2 * ethmumbai_governance_timelock_aiUnitCostWei)).isSome = true := by decide
example : ethmumbai_governance_timelock_aiMint { ethmumbai_governance_timelock_aiInit with locked := 2 } 1 ethmumbai_governance_timelock_aiUnitCostWei = none := by decide
example : ethmumbai_governance_timelock_aiAcceptOwner ethmumbai_governance_timelock_aiInit 0 = none := by decide
end LeanVerify
