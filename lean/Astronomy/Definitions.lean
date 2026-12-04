import Astronomy.Floor
import Astronomy.Core

/-!
# Astronomy, definitions (Steward depth unit D-AST)

Real types for the field's core objects: celestial coordinates
(equatorial and horizon), magnitude as a brightness order, an orbit,
and a star. These types name the concepts the bench problems in
`Astronomy.Core` use as bare numbers. Kepler's law, the colour index,
and the spectral classes are not restated here: the definitions below
refer to the Core statements of those concepts, so a proof about a
`Star` or an `Orbit` runs through the library, not a copy of it.

Units: right ascension in thousandths of an hour, declination and
altitude in thousandths of a degree (signed), azimuth in thousandths
of a degree, magnitudes in tenths as in `Astronomy.Floor.Magnitude`,
orbital period in whole years and semi-major axis in whole
astronomical units as in Core's Kepler rule.
-/

namespace Astronomy.Definitions

/-- Equatorial coordinates: where a body sits on the celestial
sphere, by right ascension and declination. -/
structure EquatorialCoords where
  raMilliHours : Nat
  decMilliDeg : Int
  deriving DecidableEq, Repr

/-- Horizon coordinates: where a body appears for one observer, by
altitude above the horizon and azimuth. -/
structure HorizonCoords where
  altitudeMilliDeg : Int
  azimuthMilliDeg : Nat
  deriving DecidableEq, Repr

/-- A body is above the horizon when its altitude is positive.
On the horizon itself (altitude zero) does not count. -/
def HorizonCoords.aboveHorizon (p : HorizonCoords) : Prop :=
  0 < p.altitudeMilliDeg

theorem horizon_above_iff (p : HorizonCoords) :
    p.aboveHorizon ↔ 0 < p.altitudeMilliDeg := Iff.rfl

theorem horizon_zenith_above :
    HorizonCoords.aboveHorizon ⟨90000, 0⟩ := by
  unfold HorizonCoords.aboveHorizon
  decide

theorem horizon_below_not_above :
    ¬ HorizonCoords.aboveHorizon ⟨-1000, 0⟩ := by
  unfold HorizonCoords.aboveHorizon
  decide

/-- Brightness order on magnitudes: a smaller magnitude number is
the brighter body. This is the Pogson convention the bench
problems use. -/
def Brighter (a b : Astronomy.Floor.Magnitude) : Prop :=
  a.tenths < b.tenths

/-- Adding the same correction (for example extinction) to two
magnitudes, in tenths. -/
def shiftMag (m : Astronomy.Floor.Magnitude) (d : Int) :
    Astronomy.Floor.Magnitude :=
  { tenths := m.tenths + d }

theorem brighter_shift_iff (a b : Astronomy.Floor.Magnitude) (d : Int) :
    Brighter (shiftMag a d) (shiftMag b d) ↔ Brighter a b := by
  simp only [Brighter, shiftMag]
  omega

theorem brighter_irrefl (a : Astronomy.Floor.Magnitude) :
    ¬ Brighter a a := by
  unfold Brighter
  omega

/-- An orbit, in the whole years and whole AU of Core's Kepler
rule. Both measures must be positive: a zero period or a zero
axis is not an orbit. Kepler's law is not built into the type;
it is the separate predicate `Orbit.IsKeplerian` below. -/
structure Orbit where
  periodYears : Nat
  semiMajorAU : Nat
  period_pos : 0 < periodYears
  axis_pos : 0 < semiMajorAU
  deriving Repr

/-- An orbit obeys Kepler's third law when Core's Kepler rule
holds for its period and axis: period squared equals axis cubed. -/
def Orbit.IsKeplerian (o : Orbit) : Prop :=
  Astronomy.Core.keplerThirdHolds o.periodYears o.semiMajorAU

/-- The scaled orbit at four times the axis and eight times the
period: the Kepler scaling family from the bench problems. -/
def Orbit.scaled (o : Orbit) : Orbit where
  periodYears := 8 * o.periodYears
  semiMajorAU := 4 * o.semiMajorAU
  period_pos := Nat.mul_pos (by decide) o.period_pos
  axis_pos := Nat.mul_pos (by decide) o.axis_pos

theorem orbit_scaled_keplerian_iff (o : Orbit) :
    o.scaled.IsKeplerian ↔ o.IsKeplerian := by
  show (8 * o.periodYears) ^ 2 = (4 * o.semiMajorAU) ^ 3 ↔
    o.periodYears ^ 2 = o.semiMajorAU ^ 3
  rw [Nat.mul_pow, Nat.mul_pow]
  show 64 * (o.periodYears ^ 2) = 64 * (o.semiMajorAU ^ 3) ↔
    o.periodYears ^ 2 = o.semiMajorAU ^ 3
  constructor
  · intro h
    omega
  · intro h
    rw [h]

theorem orbit_earth_keplerian :
    (Orbit.mk 1 1 (by decide) (by decide)).IsKeplerian :=
  Astronomy.Core.kepler_third_earth

theorem orbit_four_au_eight_years_keplerian :
    (Orbit.mk 8 4 (by decide) (by decide)).IsKeplerian :=
  Astronomy.Core.kepler_third_four_au

theorem orbit_four_au_nine_years_not_keplerian :
    ¬ (Orbit.mk 9 4 (by decide) (by decide)).IsKeplerian := by
  unfold Orbit.IsKeplerian Astronomy.Core.keplerThirdHolds
    Astronomy.Core.keplerPeriodSquared Astronomy.Core.keplerDistanceCubed
  decide

/-- A star: a position, a spectral class, blue and visual
magnitudes, and a surface temperature in kelvin. -/
structure Star where
  position : EquatorialCoords
  spectral : Astronomy.Core.SpectralClass
  bMag : Astronomy.Floor.Magnitude
  vMag : Astronomy.Floor.Magnitude
  temperatureK : Nat
  deriving Repr

/-- The colour index of a star, B minus V, in hundredths of a
magnitude, computed by Core's colour index rule. The magnitudes
are in tenths, so each is multiplied by ten first. -/
def Star.bvHundredths (s : Star) : Int :=
  Astronomy.Core.colourIndexHundredths
    (10 * s.bMag.tenths) (10 * s.vMag.tenths)

theorem star_bv_eq (s : Star) :
    s.bvHundredths = 10 * (s.bMag.tenths - s.vMag.tenths) := by
  unfold Star.bvHundredths Astronomy.Core.colourIndexHundredths
  omega

/-- A star has a negative colour index exactly when its blue
magnitude is the brighter of its two magnitudes. -/
theorem star_bv_negative_iff (s : Star) :
    s.bvHundredths < 0 ↔ Brighter s.bMag s.vMag := by
  rw [star_bv_eq]
  unfold Brighter
  omega

/-- The Sun as a star record: G class, 5778 kelvin, the value the
bench problems use for the G interval. -/
def sunStar : Star where
  position := ⟨6300, 0⟩
  spectral := Astronomy.Core.SpectralClass.G
  bMag := { tenths := 54 }
  vMag := { tenths := 48 }
  temperatureK := 5778

theorem sun_star_is_G :
    sunStar.spectral = Astronomy.Core.SpectralClass.G := rfl

theorem sun_star_temperature_in_G_interval :
    Astronomy.Core.tempInStellarClass sunStar.temperatureK
      sunStar.spectral := by
  unfold sunStar Astronomy.Core.tempInStellarClass
    Astronomy.Core.stellarClassLowerK Astronomy.Core.stellarClassUpperK
  decide

end Astronomy.Definitions
