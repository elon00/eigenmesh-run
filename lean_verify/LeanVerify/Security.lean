import LeanVerify.Invariants
namespace LeanVerify
theorem eigenmesh_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : eigenmesh_runMint st amt val = none := by
  simp [eigenmesh_runMint, hLock]

theorem eigenmesh_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * eigenmesh_runUnitCostWei) : eigenmesh_runMint st amt val = none := by
  unfold eigenmesh_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem eigenmesh_run_zero_owner_rejected (st : ContractState) :
    eigenmesh_runAcceptOwner st 0 = none := by
  simp [eigenmesh_runAcceptOwner]
end LeanVerify
