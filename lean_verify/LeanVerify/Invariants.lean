import LeanVerify.Transitions
namespace LeanVerify
def hayabusa_asteroid_dockSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hayabusa_asteroid_dockMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
