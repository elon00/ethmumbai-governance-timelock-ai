import LeanVerify.Security
namespace LeanVerify
theorem ethmumbai_governance_timelock_ai_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : ethmumbai_governance_timelock_aiMint st amt val = some st') :
    st'.totalSupply <= ethmumbai_governance_timelock_aiMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold ethmumbai_governance_timelock_aiMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem ethmumbai_governance_timelock_ai_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : ethmumbai_governance_timelock_aiMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold ethmumbai_governance_timelock_aiMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
