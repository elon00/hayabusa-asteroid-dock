import LeanVerify.Security
namespace LeanVerify
theorem hayabusa_asteroid_dock_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : hayabusa_asteroid_dockMint st amt val = some st') :
    st'.totalSupply <= hayabusa_asteroid_dockMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold hayabusa_asteroid_dockMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem hayabusa_asteroid_dock_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : hayabusa_asteroid_dockMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold hayabusa_asteroid_dockMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
