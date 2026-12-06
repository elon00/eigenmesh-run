-- Grounded in eigenmesh-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def eigenmesh_runUnitCostWei : Nat := 100000
def eigenmesh_runMaxCap : Nat := 10000
def eigenmesh_runDecimals : Nat := 18
inductive EigenmeshRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
