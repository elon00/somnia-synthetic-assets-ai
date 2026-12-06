import LeanVerify.Invariants
namespace LeanVerify
theorem somnia_synthetic_assets_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : somnia_synthetic_assets_aiMint st amt val = none := by
  simp [somnia_synthetic_assets_aiMint, hLock]

theorem somnia_synthetic_assets_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * somnia_synthetic_assets_aiUnitCostWei) : somnia_synthetic_assets_aiMint st amt val = none := by
  unfold somnia_synthetic_assets_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem somnia_synthetic_assets_ai_zero_owner_rejected (st : ContractState) :
    somnia_synthetic_assets_aiAcceptOwner st 0 = none := by
  simp [somnia_synthetic_assets_aiAcceptOwner]
end LeanVerify
