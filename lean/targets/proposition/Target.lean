import Mathlib.Data.List.Basic

/-- The mover comes first. Each Boolean is true for antagonistic tie-breaking. -/
abbrev SubtractionConvention := Bool × Bool

def subtractionFvF : SubtractionConvention := (false, false)
def subtractionAvF : SubtractionConvention := (true, false)
def subtractionFvA : SubtractionConvention := (false, true)
def subtractionAvA : SubtractionConvention := (true, true)

/-- Role reversal at every move. -/
def swapSubtractionPlayers (convention : SubtractionConvention) : SubtractionConvention := Prod.swap convention

/-- Maximize the mover’s payoff and use the opponent’s payoff to resolve ties. -/
private def chooseSubtractionOutcome (convention : SubtractionConvention) (left right : Nat × Nat) : Nat × Nat :=
  if left.1 > right.1 then left
  else if left.1 < right.1 then right
  else if convention.1 then
    if left.2 ≤ right.2 then left else right
  else if right.2 ≤ left.2 then left else right

/-- Select the preferred payoff pair, or return zero when there is no legal move. -/
private def bestSubtractionOutcome (convention : SubtractionConvention) : List (Nat × Nat) → Nat × Nat
  | [] => (0, 0)
  | first :: rest => if rest.isEmpty then first else chooseSubtractionOutcome convention first (bestSubtractionOutcome convention rest)

/-- A table row stores the four payoff pairs for a single heap. -/
private abbrev SubtractionOutcomeRow := ((Nat × Nat) × (Nat × Nat)) × ((Nat × Nat) × (Nat × Nat))

private def zeroSubtractionOutcomeRow : SubtractionOutcomeRow := (((0, 0), (0, 0)), ((0, 0), (0, 0)))

private def lookupSubtractionOutcomeRow : List SubtractionOutcomeRow → Nat → SubtractionOutcomeRow
  | [], _ => zeroSubtractionOutcomeRow
  | row :: _, 0 => row
  | _ :: rest, heap + 1 => lookupSubtractionOutcomeRow rest heap

private def readSubtractionOutcomeRow (row : SubtractionOutcomeRow) (convention : SubtractionConvention) : Nat × Nat :=
  if convention.1 then (if convention.2 then row.2.2 else row.2.1)
  else (if convention.2 then row.1.2 else row.1.1)

private def readSubtractionOutcomeTable (table : List SubtractionOutcomeRow) (heap : Nat) (convention : SubtractionConvention) : Nat × Nat :=
  readSubtractionOutcomeRow (lookupSubtractionOutcomeRow table heap) convention

private def legalSubtractions (subtractions : List Nat) (heap : Nat) : List Nat :=
  subtractions.filter fun step => decide (0 < step ∧ step ≤ heap)

private def subtractionOutcomeCandidates (subtractions : List Nat) (heap : Nat) (convention : SubtractionConvention)
    (previous : Nat → SubtractionConvention → Nat × Nat) : List (Nat × Nat) :=
  (legalSubtractions subtractions heap).map fun step =>
    let continuation := previous (heap - step) (swapSubtractionPlayers convention)
    (continuation.2 + step, continuation.1)

private def nextSubtractionOutcomeRow (subtractions : List Nat) (heap : Nat) (table : List SubtractionOutcomeRow) : SubtractionOutcomeRow :=
  let entry := fun convention =>
    bestSubtractionOutcome convention (subtractionOutcomeCandidates subtractions heap convention (readSubtractionOutcomeTable table))
  ((entry subtractionFvF, entry subtractionFvA), (entry subtractionAvF, entry subtractionAvA))

private def tabulateSubtractionOutcomes (subtractions : List Nat) : Nat → List SubtractionOutcomeRow
  | 0 => []
  | heap + 1 => let previous := tabulateSubtractionOutcomes subtractions heap
    previous ++ [nextSubtractionOutcomeRow subtractions heap previous]

/-- The ordered PSPE payoffs for the mover and the other player. -/
def subtractionOutcome (subtractions : List Nat) (convention : SubtractionConvention) (heap : Nat) : Nat × Nat :=
  readSubtractionOutcomeTable (tabulateSubtractionOutcomes subtractions (heap + 1)) heap convention

/-- Bhagat–Kulkarni–Larsson–Murali Conjecture 4, arXiv:2510.24280v2, p. 5. -/
def wishpool_target_prop : Prop :=
  ∀ (subtractions : List Nat), subtractions ≠ [] → (∀ s ∈ subtractions, 0 < s) →
    subtractions.Nodup → ∀ heap : Nat,
      (subtractionOutcome subtractions subtractionAvA heap).1 ≤ (subtractionOutcome subtractions subtractionFvF heap).1 ∧
      (subtractionOutcome subtractions subtractionAvA heap).2 ≤ (subtractionOutcome subtractions subtractionFvF heap).2
