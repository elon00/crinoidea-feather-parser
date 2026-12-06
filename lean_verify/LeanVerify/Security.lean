import LeanVerify.Invariants
namespace LeanVerify
theorem crinoidea_feather_parser_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : crinoidea_feather_parserMint st amt val = none := by
  simp [crinoidea_feather_parserMint, hLock]

theorem crinoidea_feather_parser_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * crinoidea_feather_parserUnitCostWei) : crinoidea_feather_parserMint st amt val = none := by
  unfold crinoidea_feather_parserMint
  simp [Nat.not_le_of_lt hUnder]

theorem crinoidea_feather_parser_zero_owner_rejected (st : ContractState) :
    crinoidea_feather_parserAcceptOwner st 0 = none := by
  simp [crinoidea_feather_parserAcceptOwner]
end LeanVerify
