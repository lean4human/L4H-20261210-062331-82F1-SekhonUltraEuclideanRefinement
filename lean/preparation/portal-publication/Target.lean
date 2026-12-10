import Mathlib

-- Sekhon, arXiv:2604.24399v2, §5 and Definitions 2.1, 2.5 and 2.8.
-- Definitions adapted from TrureTuring at revision 60e05b8f00446405fcf3d4251896a4c004852ef7.
universe u

abbrev SekhonUltraRefinement.Nonzero (R : Type u) [Zero R] := {a : R // a ≠ 0}

def SekhonUltraRefinement.Euclidean {R : Type u} [CommRing R] (f : SekhonUltraRefinement.Nonzero R → ℕ) : Prop :=
  ∀ (a b : R) (hb : b ≠ 0), ∃ q r : R,
    a = q * b + r ∧ (r = 0 ∨ ∃ hr : r ≠ 0, f ⟨r, hr⟩ < f ⟨b, hb⟩)

def SekhonUltraRefinement.MaxInequality {R : Type u} [CommRing R] (f : SekhonUltraRefinement.Nonzero R → ℕ) : Prop :=
  ∀ (a b : SekhonUltraRefinement.Nonzero R) (hab : (a : R) + (b : R) ≠ 0),
    f ⟨(a : R) + (b : R), hab⟩ ≤ max (f a) (f b)

def SekhonUltraRefinement.UltraEuclidean {R : Type u} [CommRing R] (f : SekhonUltraRefinement.Nonzero R → ℕ) : Prop :=
  SekhonUltraRefinement.Euclidean f ∧ SekhonUltraRefinement.MaxInequality f

def SekhonUltraRefinement.nonzeroMul {R : Type u} [CommRing R] [IsDomain R]
    (a c : SekhonUltraRefinement.Nonzero R) : SekhonUltraRefinement.Nonzero R :=
  ⟨(a : R) * (c : R), mul_ne_zero a.property c.property⟩

private theorem SekhonUltraRefinement.multipleValue_exists {R : Type u} [CommRing R] [IsDomain R]
    (f : SekhonUltraRefinement.Nonzero R → ℕ) (a : SekhonUltraRefinement.Nonzero R) :
    ∃ n : ℕ, ∃ c : SekhonUltraRefinement.Nonzero R, f (SekhonUltraRefinement.nonzeroMul a c) = n :=
  ⟨f (SekhonUltraRefinement.nonzeroMul a ⟨1, one_ne_zero⟩), ⟨1, one_ne_zero⟩, rfl⟩

/-- The attained minimum over every nonzero multiplier. -/
noncomputable def SekhonUltraRefinement.refinement {R : Type u} [CommRing R] [IsDomain R]
    (f : SekhonUltraRefinement.Nonzero R → ℕ) (a : SekhonUltraRefinement.Nonzero R) : ℕ :=
  @Nat.find _ (Classical.decPred _) (SekhonUltraRefinement.multipleValue_exists f a)

def wishpool_target_prop : Prop :=
  ∀ (R : Type) [CommRing R] [IsDomain R] (f : SekhonUltraRefinement.Nonzero R → ℕ),
    SekhonUltraRefinement.UltraEuclidean f →
      SekhonUltraRefinement.UltraEuclidean (SekhonUltraRefinement.refinement f)
