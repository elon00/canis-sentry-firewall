import LeanVerify.Security
namespace LeanVerify
theorem canis_sentry_firewall_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : canis_sentry_firewallMint st amt val = some st') :
    st'.totalSupply <= canis_sentry_firewallMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold canis_sentry_firewallMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem canis_sentry_firewall_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : canis_sentry_firewallMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold canis_sentry_firewallMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
