import LeanVerify.Invariants
namespace LeanVerify
theorem partitionx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : partitionx_runMint st amt val = none := by
  simp [partitionx_runMint, hLock]

theorem partitionx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * partitionx_runUnitCostWei) : partitionx_runMint st amt val = none := by
  unfold partitionx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem partitionx_run_zero_owner_rejected (st : ContractState) :
    partitionx_runAcceptOwner st 0 = none := by
  simp [partitionx_runAcceptOwner]
end LeanVerify
