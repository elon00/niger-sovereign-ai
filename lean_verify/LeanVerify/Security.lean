import LeanVerify.Invariants
namespace LeanVerify
theorem niger_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : niger_sovereign_aiExecute st n c sig = none := by
  simp [niger_sovereign_aiExecute, hP]

theorem niger_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    niger_sovereign_aiExecute st n c false = none := by
  simp [niger_sovereign_aiExecute]

theorem niger_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : niger_sovereign_aiExecute st n c sig = none := by
  unfold niger_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
