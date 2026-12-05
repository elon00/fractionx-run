import LeanVerify.Correctness
namespace LeanVerify
def fractionx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fractionx_runMint fractionx_runInit 2 (2 * fractionx_runUnitCostWei)).isSome = true := by decide
example : fractionx_runMint { fractionx_runInit with locked := 2 } 1 fractionx_runUnitCostWei = none := by decide
example : fractionx_runAcceptOwner fractionx_runInit 0 = none := by decide
end LeanVerify
