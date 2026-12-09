import Mathlib

open scoped BigOperators
open Finset

universe u

/- The finite-selection formulation follows TrureTuring (Apache-2.0),
   D5/S3/Combinatorics/Graph/Distances/PathTransmission.lean. -/

/-- The sum of the graph distances from a vertex to all vertices. -/
noncomputable def TamuraPalaciosPetojevic72.transmission {V : Type u} [Fintype V]
    (G : SimpleGraph V) (v : V) : ℤ :=
  ∑ w : V, (G.dist v w : ℤ)

private def TamuraPalaciosPetojevic72.selectionDifference {V : Type u}
    (f : V → ℚ) (high low : Finset V) : ℚ :=
  (∑ v ∈ high, f v) - ∑ v ∈ low, f v

private noncomputable def TamuraPalaciosPetojevic72.selectionDifferences
    {V : Type u} [Fintype V] (f : V → ℚ) (k : ℕ) : Finset ℚ :=
  open Classical in
  let choices := (univ : Finset V).powersetCard k
  insert 0 ((choices ×ˢ choices).image (fun p =>
    TamuraPalaciosPetojevic72.selectionDifference f p.1 p.2))

/-- For admissible `k`, the maximum is the sum of the largest `k` transmissions
minus the sum of the smallest `k`. The selections are of vertices, so equal
transmissions at distinct vertices contribute separately. -/
noncomputable def TamuraPalaciosPetojevic72.tailDifference {V : Type u} [Fintype V]
    (G : SimpleGraph V) (k : ℕ) : ℚ :=
  (TamuraPalaciosPetojevic72.selectionDifferences
    (fun v => (TamuraPalaciosPetojevic72.transmission G v : ℚ)) k).max' (by
      classical
      simp [TamuraPalaciosPetojevic72.selectionDifferences])

/-- Tamura–Palacios–Petojević, arXiv:2612.03860v1, Conjecture 7.2. -/
def wishpool_target_prop : Prop :=
  ∀ (V : Type u) [Fintype V] (T : SimpleGraph V) (k : ℕ),
    T.IsTree → 1 ≤ k → k ≤ Fintype.card V / 2 →
      TamuraPalaciosPetojevic72.tailDifference T k ≤
        TamuraPalaciosPetojevic72.tailDifference (SimpleGraph.pathGraph (Fintype.card V)) k
