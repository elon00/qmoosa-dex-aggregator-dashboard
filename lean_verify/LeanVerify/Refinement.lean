import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_dex_aggregator_dashboardInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_dex_aggregator_dashboardMint qmoosa_dex_aggregator_dashboardInit 2 (2 * qmoosa_dex_aggregator_dashboardUnitCostWei)).isSome = true := by decide
example : qmoosa_dex_aggregator_dashboardMint { qmoosa_dex_aggregator_dashboardInit with locked := 2 } 1 qmoosa_dex_aggregator_dashboardUnitCostWei = none := by decide
example : qmoosa_dex_aggregator_dashboardAcceptOwner qmoosa_dex_aggregator_dashboardInit 0 = none := by decide
end LeanVerify
