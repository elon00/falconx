-- Grounded in falconx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def falconxUnitCostWei : Nat := 1
def falconxMaxCap : Nat := 10000
def falconxDecimals : Nat := 9
inductive FalconxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
