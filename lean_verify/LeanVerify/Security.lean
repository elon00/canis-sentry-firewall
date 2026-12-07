import LeanVerify.Invariants
namespace LeanVerify
theorem canis_sentry_firewall_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : canis_sentry_firewallMint st amt val = none := by
  simp [canis_sentry_firewallMint, hLock]

theorem canis_sentry_firewall_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * canis_sentry_firewallUnitCostWei) : canis_sentry_firewallMint st amt val = none := by
  unfold canis_sentry_firewallMint
  simp [Nat.not_le_of_lt hUnder]

theorem canis_sentry_firewall_zero_owner_rejected (st : ContractState) :
    canis_sentry_firewallAcceptOwner st 0 = none := by
  simp [canis_sentry_firewallAcceptOwner]
end LeanVerify
