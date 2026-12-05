import LeanVerify.Invariants
namespace LeanVerify
theorem gramdao_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : gramdao_aiExecute st n c sig = none := by
  simp [gramdao_aiExecute, hP]

theorem gramdao_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    gramdao_aiExecute st n c false = none := by
  simp [gramdao_aiExecute]

theorem gramdao_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : gramdao_aiExecute st n c sig = none := by
  unfold gramdao_aiExecute
  rw [hSeen]
  simp
end LeanVerify
