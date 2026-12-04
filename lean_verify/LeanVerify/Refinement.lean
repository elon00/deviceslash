import LeanVerify.Correctness
namespace LeanVerify
def deviceslashInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (deviceslashMint deviceslashInit 2 (2 * deviceslashUnitCostWei)).isSome = true := by decide
example : deviceslashMint { deviceslashInit with locked := 2 } 1 deviceslashUnitCostWei = none := by decide
example : deviceslashAcceptOwner deviceslashInit 0 = none := by decide
end LeanVerify
