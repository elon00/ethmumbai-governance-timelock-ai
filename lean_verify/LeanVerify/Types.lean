-- Grounded in ethmumbai-governance-timelock-ai (contracts/EMGOVProtocol.sol, src/main.rs, tests/reality_check_harness.py)
namespace LeanVerify
def ethmumbai_governance_timelock_aiUnitCostWei : Nat := 100000
def ethmumbai_governance_timelock_aiMaxCap : Nat := 10000
def ethmumbai_governance_timelock_aiDecimals : Nat := 9
inductive EthmumbaiGovernanceTimelockAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
