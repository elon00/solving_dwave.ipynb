import LeanVerify.Security
namespace LeanVerify
theorem solving_dwave_ipynb_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : solving_dwave_ipynbMint st amt val = some st') :
    st'.totalSupply <= solving_dwave_ipynbMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold solving_dwave_ipynbMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem solving_dwave_ipynb_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : solving_dwave_ipynbMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold solving_dwave_ipynbMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
