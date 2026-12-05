-- Grounded in stratai (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def strataiUnitCostWei : Nat := 1
def strataiMaxCap : Nat := 10000
def strataiDecimals : Nat := 9
inductive StrataiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
