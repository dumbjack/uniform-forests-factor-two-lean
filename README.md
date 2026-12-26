# Factor-Two Negative Correlation for Uniform Forests in Lean 4

An unconditional Lean 4 formalization of the factor-two negative correlation inequality for uniform forests of finite simple graphs (`UniformForests.uniform_forests_negative_association.variants.factor_two`), matching [`FormalConjectures/Other/UniformForests.lean`](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/Other/UniformForests.lean) in [`google-deepmind/formal-conjectures`](https://github.com/google-deepmind/formal-conjectures).

## Statement

For every finite simple graph $G$ on a finite vertex type $V$ and every pair of distinct edges $e \neq f$ in $G$,

$$\mathrm{numForests}(G, \{e, f\}) \cdot \mathrm{numForests}(G, \emptyset) \le 2 \cdot \mathrm{numForests}(G, \{e\}) \cdot \mathrm{numForests}(G, \{f\}),$$

where $\mathrm{numForests}(G, X)$ counts the acyclic subgraphs $F \le G$ whose edge set contains $X$.

The factor 2 is part of the conclusion. The stronger factor-1 question for arbitrary forests is outside this proof.

## Proof Overview

The proof follows Petter Brändén and June Huh (2020), *Lorentzian polynomials*, Ann. of Math. 192, Propositions 4.21 and 4.25, in a self-contained elementary form inside `Solution.lean` (2,857 lines, 0 `sorry`, 0 warnings):

1. **Lorentzian Spectral Step (`AtMostOnePosEig`)**: Defines the Lorentzian signature property directly via non-positivity of the quadratic form on a hyperplane (`AtMostOnePosEig`), proves the reversed Cauchy–Schwarz inequality (`rev_cauchy_schwarz`), and establishes the Perron–Frobenius / spectral inductive step (`normalized_step`, `active_inductive_step`) using `Matrix.IsHermitian.eigenvectorBasis` and star-connectedness at the homogenizing coordinate.
2. **Finite Matroids & Contraction (`FinMatroid`)**: Formalizes finite matroids on `Fin n`, single-element contraction `FinMatroid.contract` along non-loops, and transitivity of parallelism (`FinMatroid.parallel_trans`).
3. **Homogenized Independent-Set Hessian (`matroidHess`)**: Evaluates the Hessian of $\partial_0^r P_M$ at the all-ones vector $\mathbf{1}$, proves the three Euler identities (`euler_quad_identity`, `euler_bilin_zero`, `euler_bilin_contract`), establishes the base case $d = 2$ via parallel-class partitioning and Cauchy–Schwarz (`matroidHess_base_two`), proves `AtMostOnePosEig (matroidHess M r)` by induction on $d = n - r \ge 2$ (`matroidHess_atMostOnePosEig`), and deduces the factor-two inequality for every finite matroid (`finMatroid_factor_two`).
4. **Graphic Matroid Instantiation**: Proves $|E(F)| + c(F) = |V|$ for finite forests (`card_edgeFinset_add_card_cc_of_isAcyclic`), constructs the graphic matroid `graphicMatroid` of $G$, and transfers `finMatroid_factor_two` to `UniformForests.numForests`.

## Verification

- **Toolchain**: `leanprover/lean4:v4.36.0`
- **Mathlib**: `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`
- **Build**: `lake build Solution` succeeds with 0 errors, 0 warnings, and 0 `sorry`.
- **Axioms**: `UniformForests.uniform_forests_negative_association.variants.factor_two` depends strictly on `[propext, Classical.choice, Quot.sound]`.
- **Statement Equivalence**: `set_option pp.all true` output for `UniformForests.numForests` and `UniformForests.uniform_forests_negative_association.variants.factor_two` has 0 diff between `Challenge.lean` and `Solution.lean`.

## References

- P. Brändén and J. Huh, *Lorentzian polynomials*, Ann. of Math. 192 (2020), 821–891. [arXiv:1902.03719](https://arxiv.org/abs/1902.03719)
- G. R. Grimmett and S. N. Winkler, *Negative association in uniform forests and connected graphs*, Random Structures Algorithms 24 (2004), 444–460. [arXiv:math/0302185](https://arxiv.org/abs/math/0302185)
- R. Pemantle, *Towards a theory of negative dependence*, J. Math. Phys. 41 (2000), 1371–1390. [arXiv:math/0404095](https://arxiv.org/abs/math/0404095)
- Google DeepMind, [`formal-conjectures`](https://github.com/google-deepmind/formal-conjectures) (`FormalConjectures/Other/UniformForests.lean`).

## Contributions and license

- **Project lead**: 洪浩淼 (Hong Haomiao)
- **License**: Apache-2.0 (see `LICENSE`)

Hong Haomiao directed the project and maintains the repository. Gemini Neon generated and debugged the Lean proofs. Codex reviewed the metadata, recompiled the Lean files and checked the target signatures and axioms. The intentional placeholders in `Challenge.lean` specify the comparison targets.
