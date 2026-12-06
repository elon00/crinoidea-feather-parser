import LeanVerify.Transitions
namespace LeanVerify
def crinoidea_feather_parserSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= crinoidea_feather_parserMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
