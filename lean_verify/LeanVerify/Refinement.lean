import LeanVerify.Correctness
namespace LeanVerify
def bridgxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bridgxMint bridgxInit 2 (2 * bridgxUnitCostWei)).isSome = true := by decide
example : bridgxMint { bridgxInit with locked := 2 } 1 bridgxUnitCostWei = none := by decide
example : bridgxAcceptOwner bridgxInit 0 = none := by decide
end LeanVerify
