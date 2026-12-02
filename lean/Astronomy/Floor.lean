import Init

/-!
# Astronomy, floor

This file states the first definitions for this field.
A claim in this field can be stated in Lean only after these definitions exist.
This file uses Lean core only. Every proof in this file is complete.
-/

namespace Astronomy.Floor

inductive SpectralClass where
  | O | B | A | F | G | K | M
  deriving DecidableEq, Repr

/-- A magnitude value, stored as a whole number of tenths. -/
structure Magnitude where
  tenths : Int
  deriving DecidableEq, Repr

/-- Redshift, stored as a whole number of thousandths. -/
structure Redshift where
  thousandths : Nat
  deriving DecidableEq, Repr

/-- Zero redshift means no shift. -/
def Redshift.isZero (z : Redshift) : Bool :=
  z.thousandths == 0

theorem zero_redshift_isZero : Redshift.isZero { thousandths := 0 } = true := rfl

end Astronomy.Floor
