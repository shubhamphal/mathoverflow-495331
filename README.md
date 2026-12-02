# Von Neumann Regular Rings with Arbitrary Left and Right Global Dimensions in ZFC (MathOverflow 495331)

Unconditional ZFC Lean 4 affirmative resolution and sharp minimum-cardinality strengthening of
[MathOverflow question 495331](https://mathoverflow.net/questions/495331) (*"Is there a von Neumann
regular ring with arbitrary left and right global dimensions?"*, posed by Guillerme C. Cruz on
May 28, 2025), together with a standalone AMS LaTeX paper.

## Main Results

A unital associative ring $R$ is *von Neumann regular* (`IsVonNeumannRegular R`) if for every
$a \in R$ there exists $x \in R$ with $a x a = a$. Its *left global dimension*
$\mathrm{l.gldim}(R) \in \mathbb{N} \cup \{\infty\}$ (`leftGlobalDim R : ℕ∞`) is the supremum of all
$k \in \mathbb{N}$ such that $\mathrm{Ext}_R^k(M, N) \neq 0$ for some left $R$-modules $M, N$, and
its *right global dimension* is $\mathrm{r.gldim}(R) = \mathrm{l.gldim}(R^{\mathrm{op}})$
(`rightGlobalDim R : ℕ∞`).

For each integer $d \ge 0$, fix sets $\Omega_j$ of cardinality $|\Omega_j| = \aleph_j$
($0 \le j \le d$) and form the characteristic-$2$ purely transcendental function field
$K_d = \mathrm{Frac}(\mathbb{F}_2[t_\xi : \xi \in \Omega_d])$. Constructing the $(d + 1)$-fold
tensor-product algebra

$$A_d = T_0 \otimes_{K_d} T_1 \otimes_{K_d} \cdots \otimes_{K_d} T_d, \qquad T_j = K_d \cdot 1 \oplus (V \otimes_{K_d} W_j),$$

where $V = K_d^{(\mathbb{N})}$ and $W_j$ is spanned by the coordinate functionals $\delta_m$
($m \in \mathbb{N}$) together with the Vandermonde evaluation functionals
$\phi_{j,\alpha}(k) = t_{j,\alpha}^k$ ($\alpha \in \Omega_j$), we establish von Neumann regularity
by stratum regularity and Brown-McCoy lifting, countable generation and projectivity of all right
ideals via Kaplansky's lemma ($\mathrm{r.gldim}(A_d) = 1$), the inductive augmentation and Morita
idempotent upper bound $\mathrm{l.gldim}(A_d) \le d + 1$, the matching lower bound
$\mathrm{l.gldim}(A_d) = d + 1$ via a projective Koszul resolution of length $d + 1$ and
Kuratowski's $(d + 1)$-dimensional ZFC free-set theorem, and the sharp minimum ZFC cardinality
$|A_d| = \aleph_d$. Combining the $A_d$ with the $\mathbb{F}_2$-unitized restricted product
$A_\infty = \mathbb{F}_2 \cdot 1 + \bigoplus_{d=0}^\infty A_d$ realizing $(1, \infty)$ and
product-opposite rings $B_m \times B_n^{\mathrm{op}}$, we prove in every universe `Type u` (with no
continuum-hypothesis assumption):

1. **`Mathoverflow495331.mathoverflow_495331`**: For all $n, m \in \mathbb{N} \cup \{\infty\}$ with
   $1 \le n \le m$, there exists a unital von Neumann regular ring $R : \mathrm{Type}\ u$ with
   $\mathrm{r.gldim}(R) = n$ and $\mathrm{l.gldim}(R) = m$ (determining the complete joint spectrum
   $\{(0, 0)\} \cup \{(n, m) : 1 \le n, m \le \infty\}$ of right and left global dimensions of von
   Neumann regular rings in ZFC).
2. **`Mathoverflow495331.mathoverflow_495331_sharp_card`**: For every $d \in \mathbb{N}$, there
   exists a unital von Neumann regular ring $R : \mathrm{Type}\ u$ of sharp minimum ZFC cardinality
   $|R| = \aleph_d$ with every right ideal countably generated, $\mathrm{r.gldim}(R) = 1$, and
   $\mathrm{l.gldim}(R) = d + 1$.

All theorems use strictly standard axioms `[propext, Classical.choice, Quot.sound]` (zero `sorry`,
zero custom axioms, zero `decide` tactic or `native_decide`, zero `maxHeartbeats` overrides) and
sixteen fine-grained Mathlib imports.

## Repository Layout

- `Challenge.lean` — concise human-auditable statement module (57 lines).
- `Solution.lean` — re-exports `Mathoverflow495331` for mechanical verification by `lake comparator`.
- `Mathoverflow495331.lean` — complete self-contained Lean 4 formalization (6,669 lines).
- `paper/mathoverflow_495331.tex`, `paper/mathoverflow_495331.pdf` — standalone 12-page AMS LaTeX paper and compiled PDF.
- `comparator.json` — `lake comparator` verification specification (2 exported theorems).
- `formalization.yaml` — structured provenance, source alignment, and AI-assistance metadata.
- `LICENSE` — Apache License 2.0.

## Verification

```bash
python3 scripts/check-lean-sources.py
ruby scripts/validate-formalization.rb
lake exe cache get
lake build
./scripts/verify-comparator.sh
```

Structured according to [PalomarTemplate](https://github.com/PalomarRegistry/PalomarTemplate)
for registration at [https://submit.palomar-registry.org/](https://submit.palomar-registry.org/).
