import LeanVerify.Security
namespace LeanVerify
theorem transx_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : transxMint st amt val = some st') :
    st'.totalSupply <= transxMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold transxMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem transx_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : transxMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold transxMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
