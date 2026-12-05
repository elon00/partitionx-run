-- Grounded in partitionx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def partitionx_runUnitCostWei : Nat := 100000
def partitionx_runMaxCap : Nat := 10000
def partitionx_runDecimals : Nat := 18
inductive PartitionxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
