import LeanVerify.Correctness
namespace LeanVerify
def crinoidea_feather_parserInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (crinoidea_feather_parserMint crinoidea_feather_parserInit 2 (2 * crinoidea_feather_parserUnitCostWei)).isSome = true := by decide
example : crinoidea_feather_parserMint { crinoidea_feather_parserInit with locked := 2 } 1 crinoidea_feather_parserUnitCostWei = none := by decide
example : crinoidea_feather_parserAcceptOwner crinoidea_feather_parserInit 0 = none := by decide
end LeanVerify
