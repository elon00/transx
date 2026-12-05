import LeanVerify.Correctness
namespace LeanVerify
def transxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (transxMint transxInit 2 (2 * transxUnitCostWei)).isSome = true := by decide
example : transxMint { transxInit with locked := 2 } 1 transxUnitCostWei = none := by decide
example : transxAcceptOwner transxInit 0 = none := by decide
end LeanVerify
