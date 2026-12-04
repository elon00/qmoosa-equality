import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_equalityWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= qmoosa_equalityQuotaCap
end LeanVerify
