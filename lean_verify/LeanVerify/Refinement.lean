import LeanVerify.Correctness
namespace LeanVerify
def partitionx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (partitionx_runMint partitionx_runInit 2 (2 * partitionx_runUnitCostWei)).isSome = true := by decide
example : partitionx_runMint { partitionx_runInit with locked := 2 } 1 partitionx_runUnitCostWei = none := by decide
example : partitionx_runAcceptOwner partitionx_runInit 0 = none := by decide
end LeanVerify
