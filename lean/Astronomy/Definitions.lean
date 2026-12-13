import Astronomy.Floor
import Astronomy.Core

/-!
# Astronomy, definitions (Steward depth unit D-AST, revision 2)

Real types for the field's core objects: celestial coordinates
(equatorial and horizon), magnitudes tagged by passband and scale,
an orbit with a central mass, and a star. These types name the
concepts the bench problems in `Astronomy.Core` use as bare
numbers. Kepler's law and the colour index are not restated from
nothing here: the orbit bridge theorem below connects the general
orbit predicate to Core's `keplerThirdHolds`, and the colour index
theorems connect a star's index to Core's `colourIndexHundredths`.

Units and conventions:

- Right ascension in thousandths of an hour (a `Nat`, so it is
  never negative), declination in thousandths of a degree
  (signed). The validity bounds are fields of the coordinate
  structures, so an out-of-range coordinate is not a value of the
  type at all.
- A star's stored position is a catalog position at the star's
  stored epoch year (for example 2000 for a J2000.0 catalog). The
  type carries the epoch with the position, so no position in this
  file is an epochless claim about where a body is now. There is
  deliberately no Sun record here: the Sun's equatorial position
  changes daily, and a fixed record would state a falsehood for
  every day but one.
- Magnitudes are in tenths, as in `Astronomy.Floor.Magnitude`,
  tagged in the type by passband (B or V) and by scale (apparent
  or absolute). Brightness comparison is defined only between two
  magnitudes of the same passband and the same scale, so a
  cross-scale or cross-band comparison does not typecheck.
- Orbital period in thousandths of a year, semi-major axis in
  thousandths of an astronomical unit, central mass in
  thousandths of a solar mass.
-/

namespace Astronomy.Definitions

/-- Equatorial coordinates: where a body sits on the celestial
sphere, by right ascension and declination. The bounds are part
of the type: right ascension less than a full day, declination
between the two celestial poles. -/
structure EquatorialCoords where
  raMilliHours : Nat
  decMilliDeg : Int
  ra_lt : raMilliHours < 24000
  dec_ge : -90000 ≤ decMilliDeg
  dec_le : decMilliDeg ≤ 90000
  deriving Repr

/-- Horizon coordinates: where a body appears for one observer,
by altitude above the horizon and azimuth. The bounds are part
of the type: altitude between the nadir and the zenith, azimuth
less than a full turn. -/
structure HorizonCoords where
  altitudeMilliDeg : Int
  azimuthMilliDeg : Nat
  alt_ge : -90000 ≤ altitudeMilliDeg
  alt_le : altitudeMilliDeg ≤ 90000
  az_lt : azimuthMilliDeg < 360000
  deriving Repr

/-- A body is above the horizon when its altitude is positive.
On the horizon itself (altitude zero) does not count. -/
def HorizonCoords.aboveHorizon (p : HorizonCoords) : Prop :=
  0 < p.altitudeMilliDeg

/-- Monotonicity of being above the horizon: a body at a lower
or equal altitude than a body that is not above the horizon is
itself not above the horizon. -/
theorem horizon_not_above_of_altitude_le (p q : HorizonCoords)
    (h : p.altitudeMilliDeg ≤ q.altitudeMilliDeg)
    (hq : ¬ q.aboveHorizon) : ¬ p.aboveHorizon := by
  unfold HorizonCoords.aboveHorizon at *
  omega

/-- The declination of any equatorial coordinate is at most
90000 milli-degrees in absolute value: the bundled bounds keep
every value of the type between the two celestial poles. -/
theorem equatorial_natAbs_dec_le (c : EquatorialCoords) :
    c.decMilliDeg.natAbs ≤ 90000 := by
  have h1 := c.dec_ge
  have h2 := c.dec_le
  omega

/-- A passband: the blue (B) or visual (V) band a magnitude is
measured in. -/
inductive Passband where
  | B | V
  deriving DecidableEq, Repr

/-- A magnitude scale: apparent (as seen from Earth) or absolute
(the apparent magnitude at a distance of ten parsecs). The two
scales differ by the distance modulus, so a number on one scale
is not a number on the other. -/
inductive MagnitudeScale where
  | apparent | absolute
  deriving DecidableEq, Repr

/-- A magnitude in tenths, tagged by its passband and its scale.
The tags are type parameters, so two magnitudes can be compared
or subtracted only when the operation below is stated for their
shared tags. -/
structure TypedMagnitude (band : Passband) (scale : MagnitudeScale) where
  tenths : Int
  deriving DecidableEq, Repr

/-- The same reading as a Floor magnitude: the conversion drops
the passband and scale tags, which is exactly the information
the Floor type cannot carry. -/
def TypedMagnitude.toFloorMagnitude {band : Passband}
    {scale : MagnitudeScale} (m : TypedMagnitude band scale) :
    Astronomy.Floor.Magnitude :=
  { tenths := m.tenths }

/-- A Floor magnitude reading tagged with a passband and a
scale. The caller supplies the tags, because the Floor type
does not record them. -/
def TypedMagnitude.ofFloorMagnitude (band : Passband)
    (scale : MagnitudeScale) (m : Astronomy.Floor.Magnitude) :
    TypedMagnitude band scale :=
  { tenths := m.tenths }

/-- Brightness order on magnitudes of one passband and one
scale: a smaller magnitude number is the brighter body. This is
the Pogson convention the bench problems use. A brightness
comparison between different bands or different scales is not
well-typed, by construction. -/
def Brighter {band : Passband} {scale : MagnitudeScale}
    (a b : TypedMagnitude band scale) : Prop :=
  a.tenths < b.tenths

/-- Adding the same correction (for example extinction) to a
magnitude, in tenths. The correction stays inside the same
passband and scale. -/
def shiftMag {band : Passband} {scale : MagnitudeScale}
    (m : TypedMagnitude band scale) (d : Int) :
    TypedMagnitude band scale :=
  { tenths := m.tenths + d }

theorem brighter_shift_iff {band : Passband} {scale : MagnitudeScale}
    (a b : TypedMagnitude band scale) (d : Int) :
    Brighter (shiftMag a d) (shiftMag b d) ↔ Brighter a b := by
  simp only [Brighter, shiftMag]
  omega

theorem brighter_irrefl {band : Passband} {scale : MagnitudeScale}
    (a : TypedMagnitude band scale) :
    ¬ Brighter a a := by
  unfold Brighter
  omega

theorem brighter_trans {band : Passband} {scale : MagnitudeScale}
    (a b c : TypedMagnitude band scale)
    (hab : Brighter a b) (hbc : Brighter b c) : Brighter a c := by
  unfold Brighter at *
  omega

/-- An orbit of a body of negligible mass around a central mass,
in thousandths: period in milli-years, semi-major axis in
milli-AU, central mass in milli-solar-masses. All three measures
are positive, as fields of the type: a zero period, a zero axis,
or a zero central mass is not an orbit. -/
structure Orbit where
  periodMilliYears : Nat
  semiMajorMilliAU : Nat
  centralMassMilliSolar : Nat
  period_pos : 0 < periodMilliYears
  axis_pos : 0 < semiMajorMilliAU
  mass_pos : 0 < centralMassMilliSolar
  deriving Repr

/-- Kepler's third law in general form, as an exact relation on
the stored fixed-point values, in the normalized Newtonian
model (period in years, axis in AU, central mass in solar
masses, gravitational constant absorbed into the units):
period squared times central mass equals axis cubed. The
milli-unit scaling cancels exactly: with P = Pm/1000,
a = Am/1000, M = Mm/1000, the law P^2 * M = a^3 becomes
Pm^2 * Mm = Am^3. This is a statement about the exact stored
values, not a claim that rounded observations satisfy it
exactly. -/
def Orbit.IsKeplerian (o : Orbit) : Prop :=
  o.periodMilliYears ^ 2 * o.centralMassMilliSolar =
    o.semiMajorMilliAU ^ 3

/-- The scaled orbit at k squared times the axis and k cubed
times the period, around the same central mass: the Kepler
scaling family from the bench problems, for every positive
scale k. -/
def Orbit.scaledBy (o : Orbit) (k : Nat) (hk : 0 < k) : Orbit where
  periodMilliYears := k ^ 3 * o.periodMilliYears
  semiMajorMilliAU := k ^ 2 * o.semiMajorMilliAU
  centralMassMilliSolar := o.centralMassMilliSolar
  period_pos := Nat.mul_pos (Nat.pow_pos hk) o.period_pos
  axis_pos := Nat.mul_pos (Nat.pow_pos hk) o.axis_pos
  mass_pos := o.mass_pos

/-- The general Kepler scaling family: scaling the axis by k
squared and the period by k cubed keeps Kepler's law, and
reflects it, for every positive scale k and every central
mass. -/
theorem orbit_scaledBy_keplerian_iff (o : Orbit) (k : Nat) (hk : 0 < k) :
    (o.scaledBy k hk).IsKeplerian ↔ o.IsKeplerian := by
  show (k ^ 3 * o.periodMilliYears) ^ 2 * o.centralMassMilliSolar =
      (k ^ 2 * o.semiMajorMilliAU) ^ 3 ↔
    o.periodMilliYears ^ 2 * o.centralMassMilliSolar =
      o.semiMajorMilliAU ^ 3
  rw [Nat.mul_pow, Nat.mul_pow]
  have hk6 : 0 < k ^ 6 := Nat.pow_pos hk
  have e1 : (k ^ 3) ^ 2 = k ^ 6 := by rw [← Nat.pow_mul]
  have e2 : (k ^ 2) ^ 3 = k ^ 6 := by rw [← Nat.pow_mul]
  rw [e1, e2, Nat.mul_assoc]
  constructor
  · intro h
    exact Nat.eq_of_mul_eq_mul_left hk6 h
  · intro h
    rw [h]

/-- The whole-unit orbit of Core's Kepler rule, embedded in the
general orbit type: whole years and whole AU around one solar
mass (1000 milli-solar-masses). -/
def Orbit.ofWholeUnits (periodYears semiMajorAU : Nat)
    (hp : 0 < periodYears) (ha : 0 < semiMajorAU) : Orbit where
  periodMilliYears := 1000 * periodYears
  semiMajorMilliAU := 1000 * semiMajorAU
  centralMassMilliSolar := 1000
  period_pos := Nat.mul_pos (by decide) hp
  axis_pos := Nat.mul_pos (by decide) ha
  mass_pos := by decide

/-- Bridge to Core: the embedded whole-unit orbit obeys the
general Kepler law exactly when Core's `keplerThirdHolds` holds
for the whole-unit period and axis. So Core's one-solar-mass
rule is the whole-unit special case of the general law above,
not a separate statement. -/
theorem orbit_ofWholeUnits_keplerian_iff (periodYears semiMajorAU : Nat)
    (hp : 0 < periodYears) (ha : 0 < semiMajorAU) :
    (Orbit.ofWholeUnits periodYears semiMajorAU hp ha).IsKeplerian ↔
      Astronomy.Core.keplerThirdHolds periodYears semiMajorAU := by
  show (1000 * periodYears) ^ 2 * 1000 = (1000 * semiMajorAU) ^ 3 ↔
    Astronomy.Core.keplerPeriodSquared periodYears =
      Astronomy.Core.keplerDistanceCubed semiMajorAU
  unfold Astronomy.Core.keplerPeriodSquared
    Astronomy.Core.keplerDistanceCubed
  rw [Nat.mul_pow, Nat.mul_pow]
  have h1000 : (0 : Nat) < 1000 ^ 3 := Nat.pow_pos (by decide)
  have e1 : (1000 : Nat) ^ 2 * 1000 = 1000 ^ 3 := by decide
  have key : (1000 : Nat) ^ 2 * periodYears ^ 2 * 1000 =
      1000 ^ 3 * periodYears ^ 2 := by
    rw [Nat.mul_right_comm, e1]
  rw [key]
  constructor
  · intro h
    exact Nat.eq_of_mul_eq_mul_left h1000 h
  · intro h
    rw [h]

/-- A star: a catalog position at a stated epoch year, a
spectral class, apparent blue and visual magnitudes, and a
positive surface temperature in kelvin. The position is a valid
coordinate by construction, because `EquatorialCoords` carries
its bounds. Both magnitudes are apparent, so their difference
(the colour index) is a difference on one scale. -/
structure Star where
  position : EquatorialCoords
  epochYear : Nat
  spectral : Astronomy.Core.SpectralClass
  bMag : TypedMagnitude Passband.B MagnitudeScale.apparent
  vMag : TypedMagnitude Passband.V MagnitudeScale.apparent
  temperatureK : Nat
  temperature_pos : 0 < temperatureK
  deriving Repr

/-- The colour index of a star, B minus V, in tenths of a
magnitude: the honest precision of the stored magnitudes, which
are in tenths. Both magnitudes are apparent, so the difference
is on one scale and the distance modulus cancels out of it. -/
def Star.bvTenths (s : Star) : Int :=
  s.bMag.tenths - s.vMag.tenths

/-- Bridge to Core: Core's colour index in hundredths of the
same two magnitudes is exactly ten times this index in tenths.
The factor of ten is an exact unit conversion of the same
difference, not added precision. -/
theorem star_bv_hundredths_bridge (s : Star) :
    Astronomy.Core.colourIndexHundredths
        (10 * s.bMag.tenths) (10 * s.vMag.tenths) =
      10 * s.bvTenths := by
  unfold Star.bvTenths Astronomy.Core.colourIndexHundredths
  omega

/-- A star has a negative colour index exactly when its blue
apparent magnitude number is smaller than its visual apparent
magnitude number. This compares the two stored readings to give
the sign of B minus V; it is not a brightness comparison, which
is defined only inside one passband. -/
theorem star_bv_negative_iff (s : Star) :
    s.bvTenths < 0 ↔ s.bMag.tenths < s.vMag.tenths := by
  unfold Star.bvTenths
  omega

end Astronomy.Definitions
