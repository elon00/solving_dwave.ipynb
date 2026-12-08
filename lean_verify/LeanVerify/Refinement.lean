import LeanVerify.Correctness
namespace LeanVerify
def solving_dwave_ipynbInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (solving_dwave_ipynbMint solving_dwave_ipynbInit 2 (2 * solving_dwave_ipynbUnitCostWei)).isSome = true := by decide
example : solving_dwave_ipynbMint { solving_dwave_ipynbInit with locked := 2 } 1 solving_dwave_ipynbUnitCostWei = none := by decide
example : solving_dwave_ipynbAcceptOwner solving_dwave_ipynbInit 0 = none := by decide
end LeanVerify
