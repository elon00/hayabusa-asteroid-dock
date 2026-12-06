import LeanVerify.Correctness
namespace LeanVerify
def hayabusa_asteroid_dockInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hayabusa_asteroid_dockMint hayabusa_asteroid_dockInit 2 (2 * hayabusa_asteroid_dockUnitCostWei)).isSome = true := by decide
example : hayabusa_asteroid_dockMint { hayabusa_asteroid_dockInit with locked := 2 } 1 hayabusa_asteroid_dockUnitCostWei = none := by decide
example : hayabusa_asteroid_dockAcceptOwner hayabusa_asteroid_dockInit 0 = none := by decide
end LeanVerify
