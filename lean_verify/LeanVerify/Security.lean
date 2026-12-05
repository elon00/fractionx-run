import LeanVerify.Invariants
namespace LeanVerify
theorem fractionx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fractionx_runMint st amt val = none := by
  simp [fractionx_runMint, hLock]

theorem fractionx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fractionx_runUnitCostWei) : fractionx_runMint st amt val = none := by
  unfold fractionx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem fractionx_run_zero_owner_rejected (st : ContractState) :
    fractionx_runAcceptOwner st 0 = none := by
  simp [fractionx_runAcceptOwner]
end LeanVerify
