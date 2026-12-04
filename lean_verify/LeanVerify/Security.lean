import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_dex_aggregator_dashboard_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_dex_aggregator_dashboardMint st amt val = none := by
  simp [qmoosa_dex_aggregator_dashboardMint, hLock]

theorem qmoosa_dex_aggregator_dashboard_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_dex_aggregator_dashboardUnitCostWei) : qmoosa_dex_aggregator_dashboardMint st amt val = none := by
  unfold qmoosa_dex_aggregator_dashboardMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_dex_aggregator_dashboard_zero_owner_rejected (st : ContractState) :
    qmoosa_dex_aggregator_dashboardAcceptOwner st 0 = none := by
  simp [qmoosa_dex_aggregator_dashboardAcceptOwner]
end LeanVerify
