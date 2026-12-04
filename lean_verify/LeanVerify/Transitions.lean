import LeanVerify.State
namespace LeanVerify
def qmoosa_equalityExecute (st : NodeGuardState) (nonce cost : Nat) (sigValid : Bool) : Option NodeGuardState :=
  if st.paused || !sigValid || st.usedNonces.contains nonce || st.spent + cost > qmoosa_equalityQuotaCap then none
  else some { st with spent := st.spent + cost, usedNonces := nonce :: st.usedNonces }
end LeanVerify
