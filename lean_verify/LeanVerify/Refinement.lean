import LeanVerify.Correctness
namespace LeanVerify
def telematix_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (telematix_runMint telematix_runInit 2 (2 * telematix_runUnitCostWei)).isSome = true := by decide
example : telematix_runMint { telematix_runInit with locked := 2 } 1 telematix_runUnitCostWei = none := by decide
example : telematix_runAcceptOwner telematix_runInit 0 = none := by decide
end LeanVerify
