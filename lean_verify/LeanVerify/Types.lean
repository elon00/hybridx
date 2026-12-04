-- Grounded in hybridx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hybridxUnitCostWei : Nat := 100000
def hybridxMaxCap : Nat := 10000
def hybridxDecimals : Nat := 18
inductive HybridxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
