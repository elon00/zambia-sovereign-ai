import LeanVerify.Invariants
namespace LeanVerify
theorem zambia_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : zambia_sovereign_aiExecute st n c sig = none := by
  simp [zambia_sovereign_aiExecute, hP]

theorem zambia_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    zambia_sovereign_aiExecute st n c false = none := by
  simp [zambia_sovereign_aiExecute]

theorem zambia_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : zambia_sovereign_aiExecute st n c sig = none := by
  unfold zambia_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
