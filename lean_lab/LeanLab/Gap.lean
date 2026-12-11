import Mathlib

/-!
# GAP Claim Audit — symmetry, fixed points, and the RH gap

## The correct functional-equation statement

The completed Riemann xi-function satisfies
  ξ(s) = ξ(1 - s).

This is an equality of FUNCTION VALUES. It does not imply that
  s = 1 - s.

If ρ is a zero of ξ, the functional equation makes 1 - ρ a zero too.
The reality/conjugation symmetry also pairs conjugate zeros. Together,
these symmetries give the familiar reflection symmetry about the
vertical line Re(s) = 1/2.

The Riemann Hypothesis (RH) is the additional claim that EVERY
nontrivial zero has real part 1/2. Symmetry by itself does not prove
that claim: a zero away from the line can have a distinct reflected
zero on the other side.

## What this file proves

The first three theorems below prove elementary algebraic facts about
fixed points. The fourth identifies the fixed points of
s ↦ 1 - conj(s) with the vertical line Re(s) = 1/2.

These are useful checks on the geometry of the symmetry, but they do
not prove the xi/zeta functional equation and do not prove RH.
-//

/-- Over the rationals, the only fixed point of s ↦ 1 - s is 1/2. -/
theorem center_of_symmetry (s : ℚ) (h : s = 1 - s) : s = 1 / 2 := by
  linarith

/-- The same fixed-point fact over the real numbers. -/
theorem center_of_symmetry_real (s : ℝ) (h : s = 1 - s) : s = 1 / 2 := by
  linarith

/-- The same fixed-point fact over the complex numbers.
    Notice that this map has the single fixed point 1/2, not the
    entire vertical critical line. -/
theorem center_of_symmetry_complex (s : ℂ) (h : s = 1 - s) :
    s = 1 / 2 := by
  rw [eq_div_iff (by norm_num : (2 : ℂ) ≠ 0)]
  linear_combination h

/-- A complex number is on the critical line exactly when it is fixed
    by the reflection s ↦ 1 - conj(s).

    This is an algebraic description of the line Re(s) = 1/2. It does
    not assert that any particular zeta zero lies on that line. -/
theorem critical_line_iff_fixed_by_reflection (s : ℂ) :
    s.re = (1 / 2 : ℝ) ↔ s = 1 - Complex.conj s := by
  constructor
  · intro h
    apply Complex.ext
    · have hRe : s.re = 1 - s.re := by linarith
      simpa using hRe
    · simp
  · intro h
    have hRe := congrArg Complex.re h
    have hRe' : s.re = 1 - s.re := by simpa using hRe
    linarith

#print axioms center_of_symmetry
#print axioms center_of_symmetry_real
#print axioms center_of_symmetry_complex
#print axioms critical_line_iff_fixed_by_reflection
