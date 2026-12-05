import LeanVerify.Correctness
namespace LeanVerify
def shadowxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (shadowxMint shadowxInit 2 (2 * shadowxUnitCostWei)).isSome = true := by decide
example : shadowxMint { shadowxInit with locked := 2 } 1 shadowxUnitCostWei = none := by decide
example : shadowxAcceptOwner shadowxInit 0 = none := by decide
end LeanVerify
