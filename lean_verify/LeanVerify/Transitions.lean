import LeanVerify.State
namespace LeanVerify
def hayabusa_asteroid_dockMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * hayabusa_asteroid_dockUnitCostWei then none
  else if st.totalSupply + amount > hayabusa_asteroid_dockMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def hayabusa_asteroid_dockAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
