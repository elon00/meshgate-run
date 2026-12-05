import LeanVerify.Correctness
namespace LeanVerify
def meshgate_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (meshgate_runMint meshgate_runInit 2 (2 * meshgate_runUnitCostWei)).isSome = true := by decide
example : meshgate_runMint { meshgate_runInit with locked := 2 } 1 meshgate_runUnitCostWei = none := by decide
example : meshgate_runAcceptOwner meshgate_runInit 0 = none := by decide
end LeanVerify
