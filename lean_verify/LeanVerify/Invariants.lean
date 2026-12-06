import LeanVerify.Transitions
namespace LeanVerify
def canis_sentry_firewallSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= canis_sentry_firewallMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
