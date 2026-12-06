import LeanVerify.Correctness
namespace LeanVerify
def veris_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (veris_runMint veris_runInit 2 (2 * veris_runUnitCostWei)).isSome = true := by decide
example : veris_runMint { veris_runInit with locked := 2 } 1 veris_runUnitCostWei = none := by decide
example : veris_runAcceptOwner veris_runInit 0 = none := by decide
end LeanVerify
