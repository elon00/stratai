import LeanVerify.Correctness
namespace LeanVerify
def strataiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (strataiMint strataiInit 2 (2 * strataiUnitCostWei)).isSome = true := by decide
example : strataiMint { strataiInit with locked := 2 } 1 strataiUnitCostWei = none := by decide
example : strataiAcceptOwner strataiInit 0 = none := by decide
end LeanVerify
