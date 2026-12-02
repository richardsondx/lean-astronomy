import Init

/-!
# Astronomy, core

Textbook rules for the first gap problems of the coverage bench.
This file uses Lean core only. Every proof in this file is complete.

The rules, in the order of the coverage map:
1. Equatorial to horizon conversion: the sine of the altitude is
   sinAlt = sinDec * sinLat + cosDec * cosLat * cosHA, where Dec is
   the declination, Lat is the observer latitude, and HA is the hour
   angle. Sine and cosine inputs are whole numbers in thousandths,
   so the result comes out in billionths.
2. Sidereal and solar day: in one full orbit the Earth makes one
   more rotation against the stars than against the Sun, so the
   count of sidereal days in a span is the count of solar days plus
   the count of completed orbits. A sidereal day is 23 h 56 m 4 s
   of solar time, 86164 seconds against the 86400 seconds of a
   solar day.
3. Precession cycle period: the axis precesses at about 50
   arcseconds per year and completes the full circle of 360
   degrees, which is 1296000 arcseconds, in about 25772 years.
4. Parallax distance from angle: a star with parallax p arcseconds
   is at distance d = 1 / p parsecs.
-/

namespace Astronomy.Core

/-! ## Problem 1: equatorial to horizon conversion -/

/-- The equatorial to horizon conversion, sine form.
The inputs sinDec, sinLat, cosDec, cosLat and cosHA are in
thousandths. The sine of the altitude, in billionths, is
1000 * (sinDec * sinLat) + cosDec * cosLat * cosHA, which is the
formula sinAlt = sinDec * sinLat + cosDec * cosLat * cosHA with
the scales multiplied out. -/
def sinAltitudeNano (sinDec sinLat cosDec cosLat cosHA : Int) : Int :=
  1000 * (sinDec * sinLat) + cosDec * cosLat * cosHA

/-- A star on the meridian at the equator with declination zero
stands at the zenith: the sine of its altitude is one billion
billionths, that is 1, so the altitude is 90 degrees. -/
theorem sinAltitude_equator_meridian_zenith :
    sinAltitudeNano 0 0 1000 1000 1000 = 1000000000 := by
  decide

/-- For an object at the north celestial pole (declination
90 degrees, so sinDec is 1000 and cosDec is 0) the formula gives
the sine of the altitude as 1000 times sinLat in billionths,
which is exactly the sine of the latitude: the pole star stands
as high as the observer latitude. -/
theorem sinAltitude_pole_star (sinLat cosLat cosHA : Int) :
    sinAltitudeNano 1000 sinLat 0 cosLat cosHA
      = 1000 * (1000 * sinLat) := by
  simp [sinAltitudeNano]

/-- On the celestial equator (declination zero) at hour angle
90 degrees (cosHA is 0) the object is on the horizon: the sine
of its altitude is 0. -/
theorem sinAltitude_equator_horizon (sinLat cosLat : Int) :
    sinAltitudeNano 0 sinLat 1000 cosLat 0 = 0 := by
  simp [sinAltitudeNano]

/-- A concrete middle case: declination and latitude both with
sine 600 and cosine 800 thousandths, on the meridian (cosHA is
1000). The sine of the altitude is
1000 * 600 * 600 + 800 * 800 * 1000 = 1000000000 billionths,
that is 1: the object is at the zenith, as it must be when the
declination equals the latitude and the object crosses the
meridian. -/
theorem sinAltitude_zenith_when_dec_eq_lat :
    sinAltitudeNano 600 600 800 800 1000 = 1000000000 := by
  decide

/-! ## Problem 2: sidereal and solar day -/

/-- The length of a solar day, in seconds: 86400. -/
def solarDaySeconds : Nat := 86400

/-- The length of a sidereal day, in seconds of solar time:
86164, which is 23 hours, 56 minutes and 4 seconds. -/
def siderealDaySeconds : Nat := 86164

/-- The sidereal day is shorter than the solar day. -/
theorem sidereal_day_shorter : siderealDaySeconds < solarDaySeconds := by
  decide

/-- The difference is 236 seconds, 3 minutes and 56 seconds. -/
theorem sidereal_day_difference :
    solarDaySeconds - siderealDaySeconds = 236 := by
  decide

/-- Rotations against the stars in a span: the number of solar
days in the span plus the number of complete orbits in the span,
because each orbit adds one extra turn against the stars. -/
def siderealDays (solarDays orbits : Nat) : Nat :=
  solarDays + orbits

/-- In one year of 365 solar days and one orbit there are 366
sidereal days. -/
theorem sidereal_days_one_year : siderealDays 365 1 = 366 := by
  decide

/-- In a span with no completed orbit, sidereal days and solar
days agree. -/
theorem sidereal_days_no_orbit (n : Nat) : siderealDays n 0 = n := by
  simp [siderealDays]

/-- The sidereal count exceeds the solar count by exactly the
number of orbits. -/
theorem sidereal_days_excess (solarDays orbits : Nat) :
    siderealDays solarDays orbits - solarDays = orbits := by
  unfold siderealDays
  omega

/-! ## Problem 3: precession cycle period -/

/-- The full circle, in arcseconds: 360 degrees of 3600
arcseconds each. -/
def fullCircleArcsec : Nat := 1296000

/-- The precession rate, in arcseconds per year, rounded to a
whole number: 50. -/
def precessionRateArcsecPerYear : Nat := 50

/-- The precession period, in years: 25772, the standard rounded
value for one full turn of the axis. -/
def precessionPeriodYears : Nat := 25772

/-- The angle precessed after a number of years, in arcseconds,
at the rounded rate. -/
def precessionArcsec (years : Nat) : Nat :=
  precessionRateArcsecPerYear * years

/-- After 72 years the axis has moved 3600 arcseconds, one full
degree, at the rounded rate. -/
theorem precession_one_degree : precessionArcsec 72 = 3600 := by
  decide

/-- After the full period the rounded rate gives 1288600
arcseconds, which is 7400 arcseconds short of the full circle.
That shortfall is the rounding cost of the whole number rate. -/
theorem precession_period_close :
    precessionArcsec precessionPeriodYears = 1288600 ∧
    fullCircleArcsec - precessionArcsec precessionPeriodYears = 7400 := by
  decide

/-- Precession never moves the axis backwards: more years means
at least as much angle. -/
theorem precession_mono (a b : Nat) (h : a ≤ b) :
    precessionArcsec a ≤ precessionArcsec b := by
  unfold precessionArcsec precessionRateArcsecPerYear
  exact Nat.mul_le_mul_left 50 h

/-- Two full periods move the axis by twice the one period
angle. -/
theorem precession_two_periods :
    precessionArcsec (2 * precessionPeriodYears)
      = 2 * precessionArcsec precessionPeriodYears := by
  unfold precessionArcsec precessionRateArcsecPerYear precessionPeriodYears
  omega

/-! ## Problem 4: parallax distance from angle -/

/-- Distance from a parallax, with the parallax in thousandths
of an arcsecond and the distance in thousandths of a parsec.
The rule d = 1 / p parsecs becomes 1000000 / p in these units. -/
def parallaxDistanceMilli (parallaxMilliArcsec : Nat) : Nat :=
  1000000 / parallaxMilliArcsec

/-- A parallax of one arcsecond, 1000 thousandths, means a
distance of one parsec, 1000 thousandths of a parsec. This is
the definition of the parsec. -/
theorem parallax_one_arcsec : parallaxDistanceMilli 1000 = 1000 := by
  decide

/-- A parallax of half an arcsecond gives a distance of two
parsecs: half the angle, twice the distance. -/
theorem parallax_half_arcsec : parallaxDistanceMilli 500 = 2000 := by
  decide

/-- A parallax of a quarter of an arcsecond gives four parsecs:
quartering the angle multiplies the distance by four. -/
theorem parallax_quarter_arcsec : parallaxDistanceMilli 250 = 4000 := by
  decide

end Astronomy.Core
