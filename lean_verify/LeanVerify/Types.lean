-- Grounded in qmoosa-dex-aggregator-dashboard (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_dex_aggregator_dashboardUnitCostWei : Nat := 100000
def qmoosa_dex_aggregator_dashboardMaxCap : Nat := 10000
def qmoosa_dex_aggregator_dashboardDecimals : Nat := 18
inductive QmoosaDexAggregatorDashboardErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
