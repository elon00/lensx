-- Grounded in lensx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def lensxUnitCostWei : Nat := 1
def lensxMaxCap : Nat := 10000
def lensxDecimals : Nat := 9
inductive LensxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
