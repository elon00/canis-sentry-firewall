-- Grounded in canis-sentry-firewall (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def canis_sentry_firewallUnitCostWei : Nat := 100000
def canis_sentry_firewallMaxCap : Nat := 10000
def canis_sentry_firewallDecimals : Nat := 18
inductive CanisSentryFirewallErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
