import LeanVerify.Correctness
namespace LeanVerify
def nemesis_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (nemesis_runMint nemesis_runInit 2 (2 * nemesis_runUnitCostWei)).isSome = true := by decide
example : nemesis_runMint { nemesis_runInit with locked := 2 } 1 nemesis_runUnitCostWei = none := by decide
example : nemesis_runAcceptOwner nemesis_runInit 0 = none := by decide
end LeanVerify
