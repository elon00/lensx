import LeanVerify.Correctness
namespace LeanVerify
def lensxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (lensxMint lensxInit 2 (2 * lensxUnitCostWei)).isSome = true := by decide
example : lensxMint { lensxInit with locked := 2 } 1 lensxUnitCostWei = none := by decide
example : lensxAcceptOwner lensxInit 0 = none := by decide
end LeanVerify
