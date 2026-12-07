import LeanVerify.Invariants
namespace LeanVerify
theorem vanuatu_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : vanuatu_sovereign_aiExecute st n c sig = none := by
  simp [vanuatu_sovereign_aiExecute, hP]

theorem vanuatu_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    vanuatu_sovereign_aiExecute st n c false = none := by
  simp [vanuatu_sovereign_aiExecute]

theorem vanuatu_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : vanuatu_sovereign_aiExecute st n c sig = none := by
  unfold vanuatu_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
