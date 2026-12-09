import Mathlib.RingTheory.Polynomial.Pochhammer
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic

/-- The coefficient of degree n in the defining series for Kummer's function. -/
noncomputable def KarpSitnikKummerRatio.kummerCoeff (s c : ℝ) (n : ℕ) : ℝ :=
  (ascPochhammer ℝ n).eval s / ((ascPochhammer ℝ n).eval c * (n.factorial : ℝ))

/-- Kummer's confluent hypergeometric function. -/
noncomputable def KarpSitnikKummerRatio.kummer (s c x : ℝ) : ℝ :=
  ∑' n : ℕ, KarpSitnikKummerRatio.kummerCoeff s c n * x ^ n

/-- The quotient in equations (10) and (11). -/
noncomputable def KarpSitnikKummerRatio.ratio (a b c δ x : ℝ) : ℝ :=
  KarpSitnikKummerRatio.kummer (b + δ) c x * KarpSitnikKummerRatio.kummer a c x /
    (KarpSitnikKummerRatio.kummer (a + δ) c x * KarpSitnikKummerRatio.kummer b c x)

open KarpSitnikKummerRatio

/-- Karp and Sitnik's conjecture on both real rays. -/
def wishpool_target_prop : Prop :=
  ∀ a b c δ : ℝ, 0 < c → 0 < δ →
    ((0 < a → a < b →
        StrictAntiOn (ratio a b c δ) (Set.Ioi 0) ∧
        ratio a b c δ '' Set.Ioi 0 =
          Set.Ioo
            (Real.Gamma (a + δ) * Real.Gamma b / (Real.Gamma (b + δ) * Real.Gamma a)) 1) ∧
     (a < b → b < c - δ →
        StrictMonoOn (ratio a b c δ) (Set.Iio 0) ∧
        ratio a b c δ '' Set.Iio 0 =
          Set.Ioo
            (Real.Gamma (c - a - δ) * Real.Gamma (c - b) /
              (Real.Gamma (c - b - δ) * Real.Gamma (c - a))) 1))
