import LeanVerify.Transitions
namespace LeanVerify
def niger_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= niger_sovereign_aiQuotaCap
end LeanVerify
