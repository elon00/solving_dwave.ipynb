import LeanVerify.Invariants
namespace LeanVerify
theorem solving_dwave_ipynb_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : solving_dwave_ipynbMint st amt val = none := by
  simp [solving_dwave_ipynbMint, hLock]

theorem solving_dwave_ipynb_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * solving_dwave_ipynbUnitCostWei) : solving_dwave_ipynbMint st amt val = none := by
  unfold solving_dwave_ipynbMint
  simp [Nat.not_le_of_lt hUnder]

theorem solving_dwave_ipynb_zero_owner_rejected (st : ContractState) :
    solving_dwave_ipynbAcceptOwner st 0 = none := by
  simp [solving_dwave_ipynbAcceptOwner]
end LeanVerify
