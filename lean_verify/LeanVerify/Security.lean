import LeanVerify.Invariants
namespace LeanVerify
theorem meshgate_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : meshgate_runMint st amt val = none := by
  simp [meshgate_runMint, hLock]

theorem meshgate_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * meshgate_runUnitCostWei) : meshgate_runMint st amt val = none := by
  unfold meshgate_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem meshgate_run_zero_owner_rejected (st : ContractState) :
    meshgate_runAcceptOwner st 0 = none := by
  simp [meshgate_runAcceptOwner]
end LeanVerify
