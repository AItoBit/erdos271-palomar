/-
Copyright 2026 The Formal Conjectures Authors.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
module

public import Mathlib.Algebra.Order.Archimedean.Real.Basic

@[expose] public section

namespace StanleySequence

/-- A specification using only the mathematical seed, AP condition, and greediness. -/
structure IsStanley (n : ℕ) (b : ℕ → ℕ) : Prop where
  zero_eq : b 0 = 0
  one_eq : b 1 = n
  increasing : StrictMono b
  noAP : ∀ i j k, i < j → j < k → b i + b k ≠ 2 * b j
  greedy : ∀ k m, 1 ≤ k → b k < m →
    (∀ i j, i < j → j ≤ k → b i + m ≠ 2 * b j) → b (k + 1) ≤ m

end StanleySequence

namespace Erdos271

open StanleySequence

/-- van Doorn and Sothanaphan have noted in the comment section that Moy's proof can be
upgraded to give a fully explicit result of $a_k\leq \frac{(k-1)(k+2)}{2}+n$ for all $k\geq 0$.
Here $n>0$ and the sequence has seed $a_0=0$, $a_1=n$. -/
theorem erdos_271.variants.explicit_bound {n : ℕ} (hn : 0 < n)
    {b : ℕ → ℕ} (hb : IsStanley n b) (k : ℕ) :
    (b k : ℝ) ≤ (n : ℝ) + ((k : ℝ) - 1) * ((k : ℝ) + 2) / 2 := by
  sorry


end Erdos271
