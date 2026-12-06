import LeanVerify.Invariants
namespace LeanVerify
theorem telematix_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : telematix_runMint st amt val = none := by
  simp [telematix_runMint, hLock]

theorem telematix_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * telematix_runUnitCostWei) : telematix_runMint st amt val = none := by
  unfold telematix_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem telematix_run_zero_owner_rejected (st : ContractState) :
    telematix_runAcceptOwner st 0 = none := by
  simp [telematix_runAcceptOwner]
end LeanVerify
