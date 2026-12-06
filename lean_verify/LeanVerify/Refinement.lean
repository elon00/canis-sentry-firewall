import LeanVerify.Correctness
namespace LeanVerify
def canis_sentry_firewallInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (canis_sentry_firewallMint canis_sentry_firewallInit 2 (2 * canis_sentry_firewallUnitCostWei)).isSome = true := by decide
example : canis_sentry_firewallMint { canis_sentry_firewallInit with locked := 2 } 1 canis_sentry_firewallUnitCostWei = none := by decide
example : canis_sentry_firewallAcceptOwner canis_sentry_firewallInit 0 = none := by decide
end LeanVerify
