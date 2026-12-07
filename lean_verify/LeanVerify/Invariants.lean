import LeanVerify.Transitions
namespace LeanVerify
def vanuatu_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= vanuatu_sovereign_aiQuotaCap
end LeanVerify
