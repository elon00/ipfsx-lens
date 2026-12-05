import LeanVerify.Correctness
namespace LeanVerify
def ipfsx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ipfsx_lensMint ipfsx_lensInit 2 (2 * ipfsx_lensUnitCostWei)).isSome = true := by decide
example : ipfsx_lensMint { ipfsx_lensInit with locked := 2 } 1 ipfsx_lensUnitCostWei = none := by decide
example : ipfsx_lensAcceptOwner ipfsx_lensInit 0 = none := by decide
end LeanVerify
