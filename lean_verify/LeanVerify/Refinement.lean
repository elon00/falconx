import LeanVerify.Correctness
namespace LeanVerify
def falconxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (falconxMint falconxInit 2 (2 * falconxUnitCostWei)).isSome = true := by decide
example : falconxMint { falconxInit with locked := 2 } 1 falconxUnitCostWei = none := by decide
example : falconxAcceptOwner falconxInit 0 = none := by decide
end LeanVerify
