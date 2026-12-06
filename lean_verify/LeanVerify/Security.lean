import LeanVerify.Invariants
namespace LeanVerify
theorem veris_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : veris_runMint st amt val = none := by
  simp [veris_runMint, hLock]

theorem veris_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * veris_runUnitCostWei) : veris_runMint st amt val = none := by
  unfold veris_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem veris_run_zero_owner_rejected (st : ContractState) :
    veris_runAcceptOwner st 0 = none := by
  simp [veris_runAcceptOwner]
end LeanVerify
