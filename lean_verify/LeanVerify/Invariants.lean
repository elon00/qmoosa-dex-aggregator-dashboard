import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_dex_aggregator_dashboardSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_dex_aggregator_dashboardMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
