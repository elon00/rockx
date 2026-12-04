import LeanVerify.Correctness
namespace LeanVerify
def rockxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rockxMint rockxInit 2 (2 * rockxUnitCostWei)).isSome = true := by decide
example : rockxMint { rockxInit with locked := 2 } 1 rockxUnitCostWei = none := by decide
example : rockxAcceptOwner rockxInit 0 = none := by decide
end LeanVerify
