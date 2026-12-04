import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_equality_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : qmoosa_equalityExecute st n c sig = none := by
  simp [qmoosa_equalityExecute, hP]

theorem qmoosa_equality_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    qmoosa_equalityExecute st n c false = none := by
  simp [qmoosa_equalityExecute]

theorem qmoosa_equality_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : qmoosa_equalityExecute st n c sig = none := by
  unfold qmoosa_equalityExecute
  rw [hSeen]
  simp
end LeanVerify
