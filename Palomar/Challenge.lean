/-
Copyright 2025-2026 The Formal Conjectures Authors.
Copyright 2026 Skyler Niedzielski.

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

public import Mathlib

/-!
# Challenge: Classical Maximal Order of `ω(n)` (Erdős Problem #890 Variant)

Verbatim statement of `Erdos890.erdos_890.variants.omega_limsup` from
`google-deepmind/formal-conjectures` (`FormalConjectures/ErdosProblems/890.lean`).
-/

@[expose] public section

open Filter Finset Real
open scoped Nat.Prime ArithmeticFunction.omega

namespace Erdos890

/-- Classical maximal order of `ω(n)`: `limsup_{n→∞} ω(n) log(log n) / log n = 1`. -/
theorem erdos_890.variants.omega_limsup :
    limsup (fun n ↦ (ω n : EReal) * (log (log n) / log n)) atTop = 1 := by
  sorry

end Erdos890
