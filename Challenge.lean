module

public import Mathlib.Combinatorics.SimpleGraph.Acyclic
public import Mathlib.Data.Set.Card

@[expose] public section

open SimpleGraph

namespace UniformForests

/-- The number of forests of `G` containing every edge of `X`. A forest is an acyclic subgraph
on all vertices of `G`; the empty forest counts. -/
noncomputable def numForests {V : Type*} (G : SimpleGraph V) (X : Set (Sym2 V)) : ℕ :=
  {F : SimpleGraph V | F ≤ G ∧ F.IsAcyclic ∧ X ⊆ F.edgeSet}.ncard

/-- The inequality holds with a factor `2` on the right-hand side [BH20, Propositions 4.21 and
4.25]. -/
theorem uniform_forests_negative_association.variants.factor_two (V : Type) [Fintype V]
    (G : SimpleGraph V) (e f : Sym2 V) (he : e ∈ G.edgeSet) (hf : f ∈ G.edgeSet) (hef : e ≠ f) :
    numForests G {e, f} * numForests G ∅ ≤ 2 * (numForests G {e} * numForests G {f}) := by
  sorry

end UniformForests
