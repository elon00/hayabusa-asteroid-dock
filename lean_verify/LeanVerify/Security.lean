import LeanVerify.Invariants
namespace LeanVerify
theorem hayabusa_asteroid_dock_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hayabusa_asteroid_dockMint st amt val = none := by
  simp [hayabusa_asteroid_dockMint, hLock]

theorem hayabusa_asteroid_dock_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hayabusa_asteroid_dockUnitCostWei) : hayabusa_asteroid_dockMint st amt val = none := by
  unfold hayabusa_asteroid_dockMint
  simp [Nat.not_le_of_lt hUnder]

theorem hayabusa_asteroid_dock_zero_owner_rejected (st : ContractState) :
    hayabusa_asteroid_dockAcceptOwner st 0 = none := by
  simp [hayabusa_asteroid_dockAcceptOwner]
end LeanVerify
