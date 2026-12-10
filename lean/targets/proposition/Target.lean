import Mathlib

def SolidResolvingTournamentTarget.IsTournament {V : Type*} (R : V → V → Prop) : Prop :=
  (∀ v, ¬ R v v) ∧ ∀ u v, u ≠ v → Xor (R u v) (R v u)

noncomputable def SolidResolvingTournamentTarget.directedDistance {V : Type*}
    (R : V → V → Prop) (u v : V) : ℕ∞ :=
  letI : Quiver V := ⟨fun a b => PLift (R a b)⟩
  ⨅ p : Quiver.Path u v, (p.length : ℕ∞)

noncomputable def SolidResolvingTournamentTarget.distanceToSet {V : Type*}
    (R : V → V → Prop) (u : V) (X : Set V) : ℕ∞ :=
  ⨅ v : X, SolidResolvingTournamentTarget.directedDistance R u v

def SolidResolvingTournamentTarget.IsSolidResolving {V : Type*}
    (R : V → V → Prop) (S : Set V) : Prop :=
  ∀ (v : V) (X : Set V), X.Nonempty → X ≠ {v} →
    ∃ w : V, w ∈ S ∧ SolidResolvingTournamentTarget.directedDistance R w v ≠
      SolidResolvingTournamentTarget.distanceToSet R w X

noncomputable def SolidResolvingTournamentTarget.solidMetricDimension {V : Type*}
    [Fintype V] (R : V → V → Prop) : ℕ :=
  sInf {k : ℕ | ∃ S : Finset V,
    SolidResolvingTournamentTarget.IsSolidResolving R (S : Set V) ∧ S.card = k}

open SolidResolvingTournamentTarget

def wishpool_target_prop : Prop :=
  (∀ R : Fin 6 → Fin 6 → Prop, IsTournament R → 4 ≤ solidMetricDimension R) ∧
  (∀ R : Fin 7 → Fin 7 → Prop, IsTournament R → 5 ≤ solidMetricDimension R) ∧
  (∀ R : Fin 8 → Fin 8 → Prop, IsTournament R → 5 ≤ solidMetricDimension R) ∧
  (∀ R : Fin 9 → Fin 9 → Prop, IsTournament R → 5 ≤ solidMetricDimension R) ∧
  (∀ R : Fin 10 → Fin 10 → Prop, IsTournament R → 5 ≤ solidMetricDimension R) ∧
  (∀ R : Fin 11 → Fin 11 → Prop, IsTournament R → 6 ≤ solidMetricDimension R)
