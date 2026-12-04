import LeanVerify.Correctness
namespace LeanVerify
def microxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (microxMint microxInit 2 (2 * microxUnitCostWei)).isSome = true := by decide
example : microxMint { microxInit with locked := 2 } 1 microxUnitCostWei = none := by decide
example : microxAcceptOwner microxInit 0 = none := by decide
end LeanVerify
