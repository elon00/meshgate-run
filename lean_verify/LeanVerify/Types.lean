-- Grounded in meshgate-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def meshgate_runUnitCostWei : Nat := 100000
def meshgate_runMaxCap : Nat := 10000
def meshgate_runDecimals : Nat := 18
inductive MeshgateRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
