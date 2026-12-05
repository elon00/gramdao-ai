import LeanVerify.Transitions
namespace LeanVerify
def gramdao_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= gramdao_aiQuotaCap
end LeanVerify
