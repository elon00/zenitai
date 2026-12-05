-- Grounded in zenitai (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def zenitaiUnitCostWei : Nat := 1
def zenitaiMaxCap : Nat := 10000
def zenitaiDecimals : Nat := 9
inductive ZenitaiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
