import LeanVerify.Transitions
namespace LeanVerify
def zambia_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= zambia_sovereign_aiQuotaCap
end LeanVerify
