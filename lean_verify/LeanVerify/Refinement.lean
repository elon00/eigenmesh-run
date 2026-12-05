import LeanVerify.Correctness
namespace LeanVerify
def eigenmesh_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (eigenmesh_runMint eigenmesh_runInit 2 (2 * eigenmesh_runUnitCostWei)).isSome = true := by decide
example : eigenmesh_runMint { eigenmesh_runInit with locked := 2 } 1 eigenmesh_runUnitCostWei = none := by decide
example : eigenmesh_runAcceptOwner eigenmesh_runInit 0 = none := by decide
end LeanVerify
