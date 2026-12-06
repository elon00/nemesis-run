import LeanVerify.Invariants
namespace LeanVerify
theorem nemesis_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : nemesis_runMint st amt val = none := by
  simp [nemesis_runMint, hLock]

theorem nemesis_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * nemesis_runUnitCostWei) : nemesis_runMint st amt val = none := by
  unfold nemesis_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem nemesis_run_zero_owner_rejected (st : ContractState) :
    nemesis_runAcceptOwner st 0 = none := by
  simp [nemesis_runAcceptOwner]
end LeanVerify
