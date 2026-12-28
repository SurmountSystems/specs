/-
  PROOFS for cited interactions among numbered specifications 0 through 16.

  This module is not the specification. It imports SpecInteractions.
  One theorem states when an ordered pair is not an interaction.
  Numbered markdown remains the contract humans read.
  Specification 0017 is not an edge.
  Specification 0018 is likewise not an invented edge.
  Numbers 0019 through 0022 are assigned and are not invented citedPairs edges.
  This file does not invent cited pairs for specification 0017 or specification 0018.
-/

import SpecInteractions

namespace SpecInteractionsProofs

open SpecInteractions

theorem citedPairs_length : citedPairs.length = 162 := by native_decide

theorem number_nineteen_assigned : numberNineteenAssigned = true := rfl

theorem number_twenty_assigned : numberTwentyAssigned = true := rfl

theorem number_twenty_one_assigned : numberTwentyOneAssigned = true := rfl

theorem number_twenty_two_assigned : numberTwentyTwoAssigned = true := rfl

def pairTouchesSeventeen (p : CitedPair) : Bool :=
  p.source == 17 || p.target == 17

theorem citedPairs_not_seventeen :
    citedPairs.any pairTouchesSeventeen = false := by native_decide

def pairInRange (p : CitedPair) : Bool :=
  decide (p.source ≤ specNumberHi) && decide (p.target ≤ specNumberHi)

theorem citedPairs_inRange : citedPairs.all pairInRange = true := by native_decide

def samePair (a b : CitedPair) : Bool :=
  a.source == b.source && a.target == b.target

def listHasPair (p : CitedPair) : List CitedPair → Bool
  | [] => false
  | q :: qs => samePair p q || listHasPair p qs

def noDuplicatePairs : List CitedPair → Bool
  | [] => true
  | p :: ps => !listHasPair p ps && noDuplicatePairs ps

theorem citedPairs_noDuplicate : noDuplicatePairs citedPairs = true := by native_decide

/-- An ordered pair of specification numbers from 0 through 16, including a pair whose two numbers are equal, is not an interaction exactly when that pair is absent from `citedPairs`. -/
theorem nonInteraction_iff_absent (source target : Nat)
    (hsource : source ≤ specNumberHi) (htarget : target ≤ specNumberHi) :
    nonInteraction source target ↔ isCited source target = false := by
  unfold nonInteraction
  constructor
  · intro h
    exact h.2.2
  · intro h
    exact And.intro hsource (And.intro htarget h)

end SpecInteractionsProofs
