import Target

/-! Counterexample to Conjecture 4. Take the subtraction set S = {4, 22, 35, 38}, listed as
[4, 22, 35, 38], and the heap 161. The tabulated outcome is (84, 77) under FvF and (83, 78)
under AvA, so the second player's payoff under AvA exceeds the one under FvF. Both outcomes
are evaluated by the kernel. The witness is the one of
D5/S0/Certificates/Games/BhagatKulkarniLarssonMuraliConjectureFourRefutation.lean in
the-omega-institute/trureturing (Apache License 2.0). -/

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  have hF : subtractionOutcome [4, 22, 35, 38] subtractionFvF 161 = (84, 77) := by
    decide +kernel
  have hA : subtractionOutcome [4, 22, 35, 38] subtractionAvA 161 = (83, 78) := by
    decide +kernel
  have hb := (h [4, 22, 35, 38] (by decide) (by decide) (by decide) 161).2
  rw [hF, hA] at hb
  exact absurd hb (by decide)
