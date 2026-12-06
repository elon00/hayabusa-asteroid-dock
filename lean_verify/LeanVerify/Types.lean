-- Grounded in hayabusa-asteroid-dock (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hayabusa_asteroid_dockUnitCostWei : Nat := 100000
def hayabusa_asteroid_dockMaxCap : Nat := 10000
def hayabusa_asteroid_dockDecimals : Nat := 18
inductive HayabusaAsteroidDockErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
