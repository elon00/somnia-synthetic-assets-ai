-- Grounded in somnia-synthetic-assets-ai (contracts/SOMSYNTHProtocol.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def somnia_synthetic_assets_aiUnitCostWei : Nat := 100000
def somnia_synthetic_assets_aiMaxCap : Nat := 10000
def somnia_synthetic_assets_aiDecimals : Nat := 9
inductive SomniaSyntheticAssetsAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
