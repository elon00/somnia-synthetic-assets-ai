import LeanVerify.Correctness
namespace LeanVerify
def somnia_synthetic_assets_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (somnia_synthetic_assets_aiMint somnia_synthetic_assets_aiInit 2 (2 * somnia_synthetic_assets_aiUnitCostWei)).isSome = true := by decide
example : somnia_synthetic_assets_aiMint { somnia_synthetic_assets_aiInit with locked := 2 } 1 somnia_synthetic_assets_aiUnitCostWei = none := by decide
example : somnia_synthetic_assets_aiAcceptOwner somnia_synthetic_assets_aiInit 0 = none := by decide
end LeanVerify
