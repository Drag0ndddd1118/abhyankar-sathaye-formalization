# Disproof of the Abhyankar–Sathaye Embedding Conjecture ($n \ge 4$) in Lean 4

Self-contained Lean 4 (`v4.34.1`, Mathlib `d13f23b723b8a846827a245b89c10fc7d3f11612`) formalization disproving the **Abhyankar–Sathaye embedding conjecture** over $\mathbb{C}$ in every dimension $n \ge 4$ ([MathDB `u62a24070ec4`](https://mathdb.com/p/u62a24070ec4/abhyankar-sathaye-embedding-conjecture)).

## Main Result
- `AbhyankarSathaye.exists_noncoordinate_polynomial` / `Submission.solution`
- For every $n \ge 4$, exhibits an explicit polynomial $F \in \mathbb{C}[X_0, \dots, X_{n-1}]$ with $\mathbb{C}[X_0, \dots, X_{n-1}]/(F) \simeq_{\mathbb{C}} \mathbb{C}[Y_0, \dots, Y_{n-2}]$ that is not a coordinate of $\mathbb{C}[X_0, \dots, X_{n-1}]$ (obstructed by an explicit critical point in the fiber $F = -1$ where all partial derivatives vanish).

## Audit & Reproducibility
- **17 Lean source files** (15 modules in `OAI/AlgebraicGeometry/AbhyankarSathaye/` + `AbhyankarSathaye.lean` + silent `Submission.lean`), **0** `sorry`/`admit`, **0** `meta`/`elab`/`macro`/`import Lean`, **0** `opaque`, **0** custom `axiom`.
- **Axioms**: `[propext, Classical.choice, Quot.sound]`.
- **Exposition PDF**: `exposition/Abhyankar_Sathaye_Exposition.pdf` (2 pages).

```bash
lake exe cache get
lake build AbhyankarSathaye Submission
```
