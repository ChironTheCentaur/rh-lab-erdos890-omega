# limsup ω(n) · log log n / log n = 1, in Lean 4 (formal-conjectures' Erdős 890 variant)

Author: Sky ([@ChironTheCentaur](https://github.com/ChironTheCentaur)). Standalone package, 2026-11-26.

> **AI disclosure.** The Lean proofs and this package were written with AI assistance (Claude, by Anthropic), under
> the author's direction. The result is listed only because the Lean kernel checks it here and `#print axioms`
> shows nothing beyond Lean's three standard axioms (`propext`, `Classical.choice`, `Quot.sound`).

## The theorem

The maximal order of ω(n), the number of distinct prime factors: limsup ω(n) · log log n / log n = 1 (classical;
Hardy–Ramanujan 1917).

```lean
open Filter Finset Real
open scoped Nat.Prime ArithmeticFunction.omega

theorem Erdos890OmegaFC.erdos_890.variants.omega_limsup :
    limsup (fun n ↦ (ω n : EReal) * (log (log n) / log n)) atTop = 1
```

This is, token for token, the statement of `Erdos890.erdos_890.variants.omega_limsup` in
google-deepmind/formal-conjectures (`FormalConjectures/ErdosProblems/890.lean`, commit `ea8e3e19`, where the proof is
`sorry`), under the same `open` lines. formal-conjectures is on another Lean toolchain and cannot be imported, so the
statement is checked by text (`controls/erdos890_omega_fc_fidelity.py`). No hypothesis: no RH, no GRH.

Proof (`Erdos890OmegaFC/Main.lean`): the upper bound from ω(n)! ≤ ∏_{p | n} p ≤ n and Stirling-type bounds on
log k!; the lower bound along primorials, using θ(x) ≥ x/3 for x ≥ 2000 (`LeanClassics.RobinMertensExplicit`, from
Mathlib's Chebyshev bound).

The mathematics is classical; the formal proof is ours.

## Other Lean work we know of (searched 2026-11-26)

| where | what it has |
|---|---|
| google-deepmind/formal-conjectures `ErdosProblems/890.lean` | the statement, proof `sorry`, no `formal_proof` link |
| rjwalters/lean-genius | the statement as an `axiom` (assumed, not proved) |
| AllenGrahamHart FormalConjectures-Bench | a task for this statement, no solution |
| plby/lean-proofs `UnitFractions/ForMathlib/BasicEstimates.lean` | a divisor-function bound that would give only the upper half |
| this package | formal-conjectures' exact statement, proved |

Searched by GitHub code search (default branches only) and formal-conjectures' PR list. "None found" is a search
result with those limits, not proof that nothing exists.

## What is in the package

The import closure of the result, 8 modules (1197 lines of Lean) under their original module names.
Only Mathlib (pinned at `56a005855ea17e0b0958f73ec801ae140b0a1679`) is fetched at build time. Source commit: `2e6acf41ceced4af1b64091c9015cb8a25676c3e`.

## Verify it

```
python3 check.py
```

It runs `lake exe cache get` and `lake build` (every module), then:

* `AxiomAudit.lean`: 12 `#print axioms` lines. PASS needs every one to report only standard axioms, and the
  set of reported names to equal the set listed.
* `PlantedSorry.lean`: a planted `sorry` that the audit must report as `sorryAx`, so the audit is shown able to fail.
* `controls/Erdos890OmegaFCPlant.lean`: false variants of the statement that must fail at exactly lines 7 and 11,
  beside the true statement, which must be accepted.
* `MANIFEST.sha256`: every checked file hashes to the shipped bytes.

It writes `CHECK_RESULT.json` and exits 0 only on PASS.

On Windows, clone with `git clone -c core.autocrlf=false ...` when checking a pinned older commit; `main` carries a .gitattributes that keeps exact bytes.

Statement fidelity against formal-conjectures itself (needs a clone of it):

```
git clone https://github.com/google-deepmind/formal-conjectures FC
git -C FC checkout ea8e3e198ded6fc73efb7f5653b74b28ac4ae1a8
python3 -I controls/erdos890_omega_fc_fidelity.py FC --self-test
```
