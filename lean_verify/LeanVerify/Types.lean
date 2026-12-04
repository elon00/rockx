-- Grounded in rockx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rockxUnitCostWei : Nat := 1
def rockxMaxCap : Nat := 10000
def rockxDecimals : Nat := 9
inductive RockxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
