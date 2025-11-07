/-
Direct (paper-style) blueprint for Lemma 4.3: main assembly lemma only.
-/

import ArkLib.Data.CodingTheory.InterleavedCode.Defs
import ArkLib.Data.CodingTheory.Basic
import ArkLib.Data.CodingTheory.InterleavedCode.ProximityToRS.Aux
import Mathlib.Tactic

noncomputable section

open InterleavedCode
open Code
open scoped BigOperators

set_option linter.style.longLine false
set_option linter.unnecessarySimpa false

namespace InterleavedCode
namespace Lemma43

variable {F : Type*} [Field F] [Fintype F] [DecidableEq F]
variable {κ : Type*} [Fintype κ]
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-
Main assembly lemma: if `|F| ≥ e+2`, `3e < d(LC)`, and `Δ(U, MF) > e` with
`MF = matrixSubmoduleOfLinearCode κ LC`, then some row-combination of `U`
is strictly farther than `e` from `LC`.
-/
lemma distInterleavedCodeToCodeLB
  {IC : LawfulInterleavedCode κ ι F} {U : Matrix κ ι F} {e : ℕ}
  (hF : Nat.card F ≥ e.succ.succ)
  (he : 3 * e < Code.minDist (IC.1.LC : Set (ι → F)))
  (hU : e < distToCode U IC.1.MF)
  (hMF : IC.1.MF = matrixSubmoduleOfLinearCode κ IC.1.LC) :
  ∃ v ∈ Matrix.rowSpan U , e < distFromCode v IC.1.LC := by
  sorry

end Lemma43
end InterleavedCode
