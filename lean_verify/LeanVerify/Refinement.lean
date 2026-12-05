import LeanVerify.Correctness
namespace LeanVerify
def zenitaiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (zenitaiMint zenitaiInit 2 (2 * zenitaiUnitCostWei)).isSome = true := by decide
example : zenitaiMint { zenitaiInit with locked := 2 } 1 zenitaiUnitCostWei = none := by decide
example : zenitaiAcceptOwner zenitaiInit 0 = none := by decide
end LeanVerify
