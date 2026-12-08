import LeanVerify.State
namespace LeanVerify
def solving_dwave_ipynbMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * solving_dwave_ipynbUnitCostWei then none
  else if st.totalSupply + amount > solving_dwave_ipynbMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def solving_dwave_ipynbAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
