import LeanVerify.Security
namespace LeanVerify
theorem zenitai_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : zenitaiMint st amt val = some st') :
    st'.totalSupply <= zenitaiMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold zenitaiMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem zenitai_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : zenitaiMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold zenitaiMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
