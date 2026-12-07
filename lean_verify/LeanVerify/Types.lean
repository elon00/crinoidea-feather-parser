-- Grounded in crinoidea-feather-parser (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def crinoidea_feather_parserUnitCostWei : Nat := 100000
def crinoidea_feather_parserMaxCap : Nat := 10000
def crinoidea_feather_parserDecimals : Nat := 18
inductive CrinoideaFeatherParserErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
