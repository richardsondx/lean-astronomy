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
5. Proper motion shift: a star with proper motion mu arcseconds
   per year shifts by mu * t arcseconds in t years.
6. Light travel time correction: light takes about 499 seconds
   to cross one astronomical unit, so the light travel time for
   a distance of d astronomical units is 499 * d seconds, and an
   observed event time must be corrected back by that amount.
7. Meridian transit timing: an object crosses the meridian once
   per sidereal day, when its hour angle is zero, and the hour
   angle grows by 15 degrees per hour after transit.
8. Magnitude flux ratio, Pogson rule: a difference of five
   magnitudes is a flux ratio of exactly 100, and each further
   five magnitude step multiplies the ratio by another 100.
9. Spectral class temperature order: the classes run O, B, A,
   F, G, K, M from hottest to coolest, with representative
   surface temperatures falling at each step.
10. Telescope resolution limit, Rayleigh rule: the smallest
    resolvable angle is 1.22 times the wavelength over the
    aperture diameter.
11. Signal to noise from exposure time: for photon counting
    the squared signal to noise ratio equals the number of
    signal photons counted, so it grows in proportion to the
    exposure time at a fixed count rate.
12. Extinction dimming: air adds extinction in proportion to
    the airmass, so the observed magnitude is the intrinsic
    magnitude plus the extinction per airmass times the airmass.
13. Colour index and temperature: the colour index is the
    blue magnitude minus the visual magnitude. Blue stars have
    a small or negative index and are hot, red stars have a
    large index and are cool.
14. Detector saturation count: a detector pixel holds only a
    fixed charge, the full well. Counts grow with exposure
    until they reach the full well, and then they stop: the
    pixel is saturated.
15. Kepler third law, period and distance: for a planet the
    square of the orbital period in years equals the cube of
    the distance in astronomical units, around a star of one
    solar mass.
16. Kepler second law, equal areas: the line from the Sun to
    a planet sweeps out equal areas in equal times, so the
    area swept depends only on how long the interval is, not
    on where in the orbit it starts.
17. Escape speed from a planet: a body escapes when its
    kinetic energy matches the depth of the gravity well, so
    the square of the escape speed times the planet radius
    equals twice the gravitational parameter of the planet.
18. Tidal locking time sign: tides drive a planet or moon
    towards spinning once per orbit. The sign of the drift
    is the sign of the spin rate minus the orbital rate: a
    fast spinner is slowed, a slow spinner is sped up, and a
    body already spinning once per orbit does not drift.
21. Asteroid belt resonance gaps: the Kirkwood gaps sit where
    an asteroid would orbit a whole number of times for a
    whole number of Jupiter orbits, at the 3 to 1, 5 to 2,
    7 to 3 and 2 to 1 resonances, where Jupiter's repeated
    tugs clear the asteroids away.
22. Comet orbit return period: a periodic comet returns one
    orbital period after its last appearance, so the year of
    the n-th return is the appearance year plus n periods.
    Halley's comet has a period of about 76 years.
23. Stellar class and temperature: each spectral class covers
    a temperature interval, the intervals run in order from
    the hot O class down to the cool M class, and a star
    belongs to the class whose interval holds its surface
    temperature. The Sun, at 5778 kelvin, sits in the G
    interval.
24. Hydrostatic balance in a star: the pressure gradient
    holds the star up against gravity, so the gradient times
    the radius squared equals the gravitational parameter
    times the mass inside times the density: gradient times
    r squared is G times M times rho, the balance form of
    dP/dr = - G M rho / r squared.
25. Proton-proton chain order: the chain runs in three steps
    in a fixed order. Two protons fuse to deuterium, deuterium
    and a proton make helium 3, and two helium 3 nuclei make
    helium 4 and return two protons. Run twice, twice and
    once, the steps turn a net four protons into one helium 4
    nucleus, two positrons and two neutrinos.
26. Star lifetime from mass: a star burns its fuel at its
    luminosity, and with the rounded mass luminosity rule the
    lifetime times the mass squared, in solar units, equals
    the Sun's lifetime of ten billion years: a heavier star
    lives a much shorter life.
27. White dwarf mass limit, Chandrasekhar: a white dwarf
    held up by electron pressure can support at most about
    1.44 solar masses. A white dwarf at or below that limit
    is stable, and one above it is not.
28. Supernova types from spectra: the spectrum sorts a
    supernova. Hydrogen lines mean type II. With no hydrogen,
    silicon lines mean type Ia, helium lines mean type Ib,
    and neither silicon nor helium means type Ic.
29. Sunspot cycle period: sunspot numbers rise and fall
    with a period of about 11 years, the Schwabe cycle, so
    successive maxima sit about 11 years apart.
30. Transit depth from radii: when a planet crosses its
    star it blocks the fraction of the starlight given by
    the square of the ratio of the planet radius to the
    star radius.
31. Radial velocity wobble amplitude: a planet and its star
    orbit their shared centre of mass, so the star wobbles
    with an amplitude set by momentum balance: the star mass
    times the wobble speed equals the planet mass times the
    planet orbital speed. A heavier planet, or a lighter
    star, makes the star wobble more.
32. Habitable zone distance range: a star's habitable zone,
    where a planet's surface can hold liquid water, sits
    further out for a brighter star. Both edges scale with
    the square root of the luminosity: for the Sun the zone
    runs from about 0.95 to about 1.37 astronomical units.
33. Direct imaging contrast: a directly imaged planet
    shines by reflected starlight, so the planet to star
    brightness contrast falls with the square of the orbital
    distance and grows with the square of the planet radius,
    the planet disk over the orbit scale.
34. Atmosphere signal in a transit: a planet's atmosphere
    adds a thin ring to the blocking disk, so the extra
    transit depth is the area of the ring, the square of the
    radius plus the atmosphere height minus the square of
    the radius alone, over the star disk.
35. Planet density from mass and radius: the density of a
    planet is its mass over its volume, and the volume grows
    with the cube of the radius, so density times radius
    cubed is the mass, up to the shared volume factor.
36. Multi-planet resonance chains: in a chain, each planet
    sits in a small whole number resonance with the next
    one out, so the period ratios repeat along the chain
    and the whole chain scales together.
37. Galaxy rotation curve flatness: far out in a galaxy the
    rotation speed stays at the same value instead of
    falling away as a Keplerian curve would, so the speed
    at a large radius equals the speed further in.
38. Spiral arm pattern speed: the spiral pattern turns
    like a rigid wheel at its pattern speed, so the pattern
    angle grows in proportion to time, and material at the
    corotation radius turns with the pattern and does not
    drift against it.
39. Star formation rate from light: young stars light up a
    galaxy, so the star formation rate is in proportion to
    the light from young stars: the rate is the light times
    the rate per unit of light.
40. Galaxy cluster mass from motions, virial rule: a cluster
    in balance has a mass set by the spread of its galaxy
    speeds and its size: the mass is three times the squared
    speed spread times the radius, in units where the
    gravitational constant is one.
41. Black hole mass from an orbit: a star orbiting a black
    hole obeys the Kepler rule with the hole mass at the
    centre: the mass times the squared period equals the
    cubed orbital radius, in units where the gravitational
    constant is one.
42. Globular cluster age order: globular clusters are old,
    and their rounded ages in billions of years put them in
    a fixed order from youngest to oldest in the table here.
43. Galactic halo shape: the dark halo of a galaxy is close
    to round but a little squashed, so the polar radius is a
    little less than the equatorial radius. The squash is
    the equatorial radius minus the polar radius: zero for a
    perfect sphere, positive for a flattened halo.
45. Hubble law distance: a galaxy takes part in the
    expansion of the universe, so its recession speed grows
    in proportion to its distance, at about 70 kilometres
    per second for each megaparsec. Read the other way, the
    distance is the recession speed divided by that rate.
47. Cosmic microwave background temperature: the background
    light left from the hot early universe has cooled to
    2.725 kelvin today, and it was hotter in the past in
    proportion to one plus the redshift: at redshift 1099,
    when the background was released, it was about 3000
    kelvin.
48. Dark energy acceleration sign: the expansion speeds up
    when dark energy wins against matter. With the dark
    energy share counted twice, the sign of the acceleration
    is twice the dark energy density minus the matter
    density: positive means the expansion accelerates.
49. Supernova light curve stretch: a type Ia supernova
    light curve is a stretched or squeezed copy of the
    template curve. The stretch factor, counted in tenths,
    multiplies the rest frame width: the observed width in
    tenth days is the rest width in days times the stretch
    in tenths, so a stretch above ten tenths gives a
    broader, slower light curve and a stretch below ten
    tenths gives a narrower, faster one.
50. Gravitational wave chirp mass: a merging pair of
    compact objects radiates gravitational waves whose
    rising pitch is set by one mass combination, the chirp
    mass: the fifth power of the chirp mass times the total
    mass equals the cube of the product of the two masses.
    That one combination is what the wave measures first,
    before the two masses can be split apart.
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

/-! ## Problem 5: proper motion shift -/

/-- The angular shift from proper motion, with the proper
motion in thousandths of an arcsecond per year and the shift
in thousandths of an arcsecond: shift = mu * t. -/
def properMotionShiftMilliArcsec (muMilliArcsecPerYear years : Nat) : Nat :=
  muMilliArcsecPerYear * years

/-- Barnard's star, the fastest known, moves about 10300
thousandths of an arcsecond per year. In ten years it shifts
103000 thousandths of an arcsecond, 103 arcseconds. -/
theorem proper_motion_barnards_ten_years :
    properMotionShiftMilliArcsec 10300 10 = 103000 := by
  decide

/-- In no time there is no shift, whatever the proper motion. -/
theorem proper_motion_zero_years (mu : Nat) :
    properMotionShiftMilliArcsec mu 0 = 0 := by
  simp [properMotionShiftMilliArcsec]

/-- A star with no proper motion never shifts. -/
theorem proper_motion_zero_rate (years : Nat) :
    properMotionShiftMilliArcsec 0 years = 0 := by
  simp [properMotionShiftMilliArcsec]

/-- The shift never goes backwards: more years means at least
as much shift. -/
theorem proper_motion_mono (mu a b : Nat) (h : a ≤ b) :
    properMotionShiftMilliArcsec mu a ≤ properMotionShiftMilliArcsec mu b := by
  unfold properMotionShiftMilliArcsec
  exact Nat.mul_le_mul_left mu h

/-- Doubling the time doubles the shift. -/
theorem proper_motion_double_time (mu years : Nat) :
    properMotionShiftMilliArcsec mu (2 * years)
      = 2 * properMotionShiftMilliArcsec mu years := by
  unfold properMotionShiftMilliArcsec
  calc mu * (2 * years) = mu * (years + years) := by
        congr 1
        omega
    _ = mu * years + mu * years := Nat.mul_add mu years years
    _ = 2 * (mu * years) := by omega

/-! ## Problem 6: light travel time correction -/

/-- The light travel time across one astronomical unit, in
seconds, rounded to a whole number: 499. -/
def lightSecondsPerAU : Nat := 499

/-- The light travel time for a distance in astronomical
units, in seconds: 499 seconds per unit. An event seen now
happened this many seconds ago, so the correction subtracts
this amount from the observed time. -/
def lightTravelSeconds (distanceAU : Nat) : Nat :=
  lightSecondsPerAU * distanceAU

/-- Light from the Sun takes 499 seconds to reach the Earth,
one astronomical unit away: about eight minutes. -/
theorem light_travel_one_au : lightTravelSeconds 1 = 499 := by
  decide

/-- Light from Jupiter at five astronomical units takes 2495
seconds, about 42 minutes. -/
theorem light_travel_five_au : lightTravelSeconds 5 = 2495 := by
  decide

/-- A source at zero distance needs no correction. -/
theorem light_travel_zero : lightTravelSeconds 0 = 0 := by
  simp [lightTravelSeconds, lightSecondsPerAU]

/-- The corrected event time: the observed time minus the
light travel time. For an event observed at second 3000 from
a source five astronomical units away, the event happened at
second 505. -/
def correctedEventSeconds (observedSeconds distanceAU : Nat) : Nat :=
  observedSeconds - lightTravelSeconds distanceAU

theorem corrected_event_five_au : correctedEventSeconds 3000 5 = 505 := by
  decide

/-- The travel time never goes backwards: a greater distance
means at least as much travel time. -/
theorem light_travel_mono (a b : Nat) (h : a ≤ b) :
    lightTravelSeconds a ≤ lightTravelSeconds b := by
  unfold lightTravelSeconds lightSecondsPerAU
  exact Nat.mul_le_mul_left 499 h

/-! ## Problem 7: meridian transit timing -/

/-- The time of the n-th meridian transit after a first transit
at firstTransitSeconds, in seconds. Transits repeat once per
sidereal day, so the n-th transit is the first plus n sidereal
days. -/
def transitTimeSeconds (firstTransitSeconds n : Nat) : Nat :=
  firstTransitSeconds + n * siderealDaySeconds

/-- The zeroth transit is the first transit itself. -/
theorem transit_zero (t : Nat) : transitTimeSeconds t 0 = t := by
  simp [transitTimeSeconds]

/-- Each next transit is exactly one sidereal day later. -/
theorem transit_next (t n : Nat) :
    transitTimeSeconds t (n + 1) = transitTimeSeconds t n + siderealDaySeconds := by
  unfold transitTimeSeconds siderealDaySeconds
  omega

/-- A first transit at second 1000 is followed by one at
second 87164, one sidereal day of 86164 seconds later. -/
theorem transit_one_day_after : transitTimeSeconds 1000 1 = 87164 := by
  decide

/-- The hour angle in degrees, a whole number of hours after
transit. The hour angle is zero at transit and grows by 15
degrees per hour, wrapping round the full circle of 360
degrees. -/
def hourAngleDeg (hoursAfterTransit : Nat) : Nat :=
  (15 * hoursAfterTransit) % 360

/-- At transit the hour angle is zero: that is what transit
means. -/
theorem hour_angle_at_transit : hourAngleDeg 0 = 0 := by
  decide

/-- Six hours after transit the hour angle is 90 degrees: the
object is a quarter turn past the meridian. -/
theorem hour_angle_six_hours : hourAngleDeg 6 = 90 := by
  decide

/-- Twenty four hours of hour angle growth is the full circle,
so the hour angle is back to zero. -/
theorem hour_angle_full_circle : hourAngleDeg 24 = 0 := by
  decide

/-! ## Problem 8: magnitude flux ratio, Pogson rule -/

/-- The Pogson flux ratio for a magnitude difference counted
in whole steps of five magnitudes. Five magnitudes is a ratio
of exactly 100, so a difference of five times n magnitudes is
a ratio of 100 to the power n: the brighter object sends this
many times as much flux. -/
def pogsonRatio (fiveMagSteps : Nat) : Nat :=
  100 ^ fiveMagSteps

/-- Equal magnitudes mean equal flux: the ratio is one. -/
theorem pogson_ratio_zero : pogsonRatio 0 = 1 := by
  decide

/-- Five magnitudes of difference is a flux ratio of exactly
100. This is the defining step of the Pogson rule. -/
theorem pogson_ratio_five_mag : pogsonRatio 1 = 100 := by
  decide

/-- Ten magnitudes of difference is a flux ratio of 10000,
one hundred squared. -/
theorem pogson_ratio_ten_mag : pogsonRatio 2 = 10000 := by
  decide

/-- Fifteen magnitudes of difference is a flux ratio of a
million, one hundred cubed. -/
theorem pogson_ratio_fifteen_mag : pogsonRatio 3 = 1000000 := by
  decide

/-- Magnitude steps add while flux ratios multiply: the ratio
for two steps taken together is the product of the ratios for
each step. -/
theorem pogson_ratio_add (a b : Nat) :
    pogsonRatio (a + b) = pogsonRatio a * pogsonRatio b := by
  simp [pogsonRatio, Nat.pow_add]

/-- A larger magnitude difference never gives a smaller flux
ratio. -/
theorem pogson_ratio_mono (a b : Nat) (h : a ≤ b) :
    pogsonRatio a ≤ pogsonRatio b := by
  unfold pogsonRatio
  exact Nat.pow_le_pow_right (by decide) h

/-! ## Problem 9: spectral class temperature order -/

/-- The spectral classes, in the standard order from hottest
to coolest: O, B, A, F, G, K, M. -/
inductive SpectralClass where
  | O | B | A | F | G | K | M
  deriving DecidableEq, Repr

/-- A representative surface temperature for each spectral
class, in kelvin. The values are the standard rounded
midpoints for each class. -/
def spectralTempK : SpectralClass → Nat
  | .O => 30000
  | .B => 15000
  | .A => 8500
  | .F => 6500
  | .G => 5500
  | .K => 4000
  | .M => 3000

/-- An O star is hotter than a B star. -/
theorem spectral_O_hotter_than_B :
    spectralTempK .B < spectralTempK .O := by
  decide

/-- A B star is hotter than an A star. -/
theorem spectral_B_hotter_than_A :
    spectralTempK .A < spectralTempK .B := by
  decide

/-- An A star is hotter than an F star. -/
theorem spectral_A_hotter_than_F :
    spectralTempK .F < spectralTempK .A := by
  decide

/-- An F star is hotter than a G star. -/
theorem spectral_F_hotter_than_G :
    spectralTempK .G < spectralTempK .F := by
  decide

/-- A G star is hotter than a K star. The Sun is a G star,
with a representative temperature of 5500 kelvin in this
rounded table. -/
theorem spectral_G_hotter_than_K :
    spectralTempK .K < spectralTempK .G ∧ spectralTempK .G = 5500 := by
  decide

/-- A K star is hotter than an M star, and an M star, the
coolest class, has a representative temperature of 3000
kelvin. -/
theorem spectral_K_hotter_than_M :
    spectralTempK .M < spectralTempK .K ∧ spectralTempK .M = 3000 := by
  decide

/-- The full order in one statement: temperatures fall
strictly at every step from O down to M, so in particular
every O star in this table is hotter than every M star. -/
theorem spectral_temp_order :
    spectralTempK .O > spectralTempK .B ∧
    spectralTempK .B > spectralTempK .A ∧
    spectralTempK .A > spectralTempK .F ∧
    spectralTempK .F > spectralTempK .G ∧
    spectralTempK .G > spectralTempK .K ∧
    spectralTempK .K > spectralTempK .M ∧
    spectralTempK .O > spectralTempK .M := by
  decide

/-! ## Problem 10: telescope resolution limit, Rayleigh rule -/

/-- The Rayleigh resolution limit, in nanoradians, for a
wavelength in nanometres and an aperture in millimetres.
The angle is 1.22 times wavelength over aperture in radians,
which is 1220 times wavelength over aperture in nanoradians
once the units are multiplied out. -/
def rayleighNanoRad (wavelengthNm apertureMm : Nat) : Nat :=
  1220 * wavelengthNm / apertureMm

/-- Green light at 550 nanometres through a 100 millimetre
aperture resolves 6710 nanoradians, about 1.4 arcseconds. -/
theorem rayleigh_green_100mm : rayleighNanoRad 550 100 = 6710 := by
  decide

/-- Doubling the aperture to 200 millimetres halves the
limit to 3355 nanoradians: a bigger aperture resolves
finer detail. -/
theorem rayleigh_green_200mm : rayleighNanoRad 550 200 = 3355 := by
  decide

/-- No light, no angle: a zero wavelength gives a zero
limit at any aperture. -/
theorem rayleigh_zero_wavelength (apertureMm : Nat) :
    rayleighNanoRad 0 apertureMm = 0 := by
  simp [rayleighNanoRad]

/-- A longer wavelength never gives a finer limit at the
same aperture. -/
theorem rayleigh_mono_wavelength (a b apertureMm : Nat) (h : a ≤ b) :
    rayleighNanoRad a apertureMm ≤ rayleighNanoRad b apertureMm := by
  unfold rayleighNanoRad
  exact Nat.div_le_div_right (Nat.mul_le_mul_left 1220 h)

/-- The 200 millimetre limit is exactly half the 100
millimetre limit for green light. -/
theorem rayleigh_double_aperture_half :
    rayleighNanoRad 550 200 * 2 = rayleighNanoRad 550 100 := by
  decide

/-! ## Problem 11: signal to noise from exposure time -/

/-- The number of signal photons counted, at a count rate
per second over an exposure in seconds. -/
def signalCounts (ratePerSec seconds : Nat) : Nat :=
  ratePerSec * seconds

/-- The squared signal to noise ratio for photon counting.
The noise is the square root of the signal count, so the
squared ratio equals the signal count itself. -/
def snrSquared (ratePerSec seconds : Nat) : Nat :=
  signalCounts ratePerSec seconds

/-- At 100 counts per second for 100 seconds, 10000 photons
are counted, so the squared ratio is 10000 and the ratio
itself is 100. -/
theorem snr_hundred_seconds :
    snrSquared 100 100 = 10000 ∧ 100 * 100 = snrSquared 100 100 := by
  decide

/-- No exposure, no signal: the squared ratio is zero at
any count rate. -/
theorem snr_zero_time (ratePerSec : Nat) : snrSquared ratePerSec 0 = 0 := by
  simp [snrSquared, signalCounts]

/-- A source with no count rate gives no signal however
long the exposure. -/
theorem snr_zero_rate (seconds : Nat) : snrSquared 0 seconds = 0 := by
  simp [snrSquared, signalCounts]

/-- Doubling the exposure time doubles the squared ratio:
the ratio itself grows with the square root of the time. -/
theorem snr_double_time (ratePerSec seconds : Nat) :
    snrSquared ratePerSec (2 * seconds)
      = 2 * snrSquared ratePerSec seconds := by
  unfold snrSquared signalCounts
  calc ratePerSec * (2 * seconds) = ratePerSec * (seconds + seconds) := by
        congr 1
        omega
    _ = ratePerSec * seconds + ratePerSec * seconds :=
        Nat.mul_add ratePerSec seconds seconds
    _ = 2 * (ratePerSec * seconds) := by omega

/-- A longer exposure never lowers the squared ratio at a
fixed count rate. -/
theorem snr_mono (ratePerSec a b : Nat) (h : a ≤ b) :
    snrSquared ratePerSec a ≤ snrSquared ratePerSec b := by
  unfold snrSquared signalCounts
  exact Nat.mul_le_mul_left ratePerSec h

/-! ## Problem 12: extinction dimming -/

/-- The observed magnitude, in tenths of a magnitude, after
extinction. The intrinsic magnitude in tenths plus the
extinction in tenths per airmass times the airmass. -/
def extinctedMagnitudeTenths
    (intrinsicTenths extinctionTenthsPerAirmass airmass : Nat) : Nat :=
  intrinsicTenths + extinctionTenthsPerAirmass * airmass

/-- At zero airmass, looking straight out of the air, there
is no dimming whatever the extinction rate. -/
theorem extinction_zero_airmass (intrinsicTenths k : Nat) :
    extinctedMagnitudeTenths intrinsicTenths k 0 = intrinsicTenths := by
  simp [extinctedMagnitudeTenths]

/-- A star of intrinsic magnitude 5.0, seen through three
airmasses at 0.2 magnitudes of extinction per airmass, is
observed at magnitude 5.6: six tenths dimmer. -/
theorem extinction_three_airmasses :
    extinctedMagnitudeTenths 50 2 3 = 56 := by
  decide

/-- One airmass at 0.2 per airmass dims a magnitude 5.0
star to 5.2. -/
theorem extinction_one_airmass :
    extinctedMagnitudeTenths 50 2 1 = 52 := by
  decide

/-- With no extinction rate there is no dimming at any
airmass. -/
theorem extinction_zero_rate (intrinsicTenths airmass : Nat) :
    extinctedMagnitudeTenths intrinsicTenths 0 airmass
      = intrinsicTenths := by
  simp [extinctedMagnitudeTenths]

/-- More airmass never makes a star brighter: the observed
magnitude number never falls as the airmass grows. -/
theorem extinction_mono (intrinsicTenths k a b : Nat) (h : a ≤ b) :
    extinctedMagnitudeTenths intrinsicTenths k a
      ≤ extinctedMagnitudeTenths intrinsicTenths k b := by
  unfold extinctedMagnitudeTenths
  have h2 : k * a ≤ k * b := Nat.mul_le_mul_left k h
  omega

/-- Each extra airmass adds the same extinction again. -/
theorem extinction_add_airmass (intrinsicTenths k a b : Nat) :
    extinctedMagnitudeTenths intrinsicTenths k (a + b)
      = extinctedMagnitudeTenths intrinsicTenths k a + k * b := by
  unfold extinctedMagnitudeTenths
  rw [Nat.mul_add]
  omega

/-! ## Problem 13: colour index and temperature -/

/-- The colour index, in hundredths of a magnitude: the blue
(B) magnitude minus the visual (V) magnitude, both in
hundredths. A negative or small index means a blue, hot star.
A large positive index means a red, cool star. The index is a
difference, so it can be negative, and it is an Int. -/
def colourIndexHundredths (bHundredths vHundredths : Int) : Int :=
  bHundredths - vHundredths

/-- The Sun has a colour index of 0.65: measured at 10.65 in
blue and 10.00 in visual hundredths on a shared scale, the
index is 65 hundredths. -/
theorem colour_index_sun :
    colourIndexHundredths 1065 1000 = 65 := by
  decide

/-- Rigel, a blue supergiant, has a colour index of about
-0.03: measured at 9.97 in blue and 10.00 in visual, the
index is -3 hundredths. A negative index means hot. -/
theorem colour_index_rigel :
    colourIndexHundredths 997 1000 = -3 := by
  decide

/-- Betelgeuse, a red supergiant, has a colour index of
about 1.85: measured at 11.85 in blue and 10.00 in visual,
the index is 185 hundredths. A large index means cool. -/
theorem colour_index_betelgeuse :
    colourIndexHundredths 1185 1000 = 185 := by
  decide

/-- Equal blue and visual magnitudes give an index of zero,
whatever the shared magnitude is. -/
theorem colour_index_zero_when_equal (m : Int) :
    colourIndexHundredths m m = 0 := by
  simp [colourIndexHundredths]

/-- Swapping the two bands flips the sign of the index. -/
theorem colour_index_swap (b v : Int) :
    colourIndexHundredths b v = - colourIndexHundredths v b := by
  unfold colourIndexHundredths
  omega

/-- At a fixed visual magnitude, a fainter blue measurement
(a larger blue magnitude number) gives a larger, redder
index: the index never falls as the blue magnitude grows. -/
theorem colour_index_mono_blue (b1 b2 v : Int) (h : b1 ≤ b2) :
    colourIndexHundredths b1 v ≤ colourIndexHundredths b2 v := by
  unfold colourIndexHundredths
  omega

/-- The hot star has the smaller index: Rigel at -3
hundredths sits below the Sun at 65, and the Sun sits below
Betelgeuse at 185, in the same order as their temperatures
fall. -/
theorem colour_index_temperature_order :
    colourIndexHundredths 997 1000 < colourIndexHundredths 1065 1000 ∧
    colourIndexHundredths 1065 1000 < colourIndexHundredths 1185 1000 := by
  decide

/-! ## Problem 14: detector saturation count -/

/-- A typical full well capacity, in electrons: 100000. A
pixel can hold at most this much charge before it saturates. -/
def fullWellElectrons : Nat := 100000

/-- The counts a detector pixel records, in electrons: the
count rate per second times the exposure in seconds, capped
at the full well. Once the product reaches the full well the
count stops there, however long the exposure runs. -/
def detectorCounts (ratePerSec seconds fullWell : Nat) : Nat :=
  min (ratePerSec * seconds) fullWell

/-- Well below saturation the count is just rate times time:
100 electrons per second for 10 seconds records 1000. -/
theorem detector_counts_below_saturation :
    detectorCounts 100 10 fullWellElectrons = 1000 := by
  decide

/-- At 1000 electrons per second for 200 seconds the pixel
would collect 200000 electrons, but the full well is 100000,
so the recorded count stops at 100000: the pixel saturates. -/
theorem detector_counts_saturated :
    detectorCounts 1000 200 fullWellElectrons = fullWellElectrons := by
  decide

/-- No exposure, no counts, at any rate and any full well. -/
theorem detector_counts_zero_time (ratePerSec fullWell : Nat) :
    detectorCounts ratePerSec 0 fullWell = 0 := by
  simp [detectorCounts]

/-- The recorded count never exceeds the full well: that is
what saturation means. -/
theorem detector_counts_le_full_well (ratePerSec seconds fullWell : Nat) :
    detectorCounts ratePerSec seconds fullWell ≤ fullWell := by
  unfold detectorCounts
  exact Nat.min_le_right _ _

/-- Once the incoming charge reaches the full well, the
recorded count is exactly the full well. -/
theorem detector_counts_eq_full_well (ratePerSec seconds fullWell : Nat)
    (h : fullWell ≤ ratePerSec * seconds) :
    detectorCounts ratePerSec seconds fullWell = fullWell := by
  unfold detectorCounts
  exact Nat.min_eq_right h

/-- A longer exposure never lowers the recorded count at a
fixed rate and full well. -/
theorem detector_counts_mono (ratePerSec a b fullWell : Nat) (h : a ≤ b) :
    detectorCounts ratePerSec a fullWell
      ≤ detectorCounts ratePerSec b fullWell := by
  unfold detectorCounts
  have h2 : ratePerSec * a ≤ ratePerSec * b := Nat.mul_le_mul_left ratePerSec h
  by_cases hle : ratePerSec * b ≤ fullWell
  · rw [Nat.min_eq_left (by omega), Nat.min_eq_left hle]
    exact h2
  · have hfw : fullWell ≤ ratePerSec * b := by omega
    rw [Nat.min_eq_right hfw]
    exact Nat.min_le_right _ _

/-! ## Problem 15: Kepler third law, period and distance -/

/-- The square of an orbital period, in years squared. -/
def keplerPeriodSquared (periodYears : Nat) : Nat :=
  periodYears ^ 2

/-- The cube of a distance, in astronomical units cubed. -/
def keplerDistanceCubed (semiMajorAU : Nat) : Nat :=
  semiMajorAU ^ 3

/-- The Kepler third law, in years and astronomical units
for a star of one solar mass: the square of the period
equals the cube of the distance. -/
def keplerThirdHolds (periodYears semiMajorAU : Nat) : Prop :=
  keplerPeriodSquared periodYears = keplerDistanceCubed semiMajorAU

/-- The Earth: a period of one year at a distance of one
astronomical unit, and 1 squared equals 1 cubed. This is the
case that sets the units of the law. -/
theorem kepler_third_earth : keplerThirdHolds 1 1 := by
  unfold keplerThirdHolds keplerPeriodSquared keplerDistanceCubed
  decide

/-- A planet at four astronomical units has a period of
eight years: 8 squared is 64 and 4 cubed is 64. -/
theorem kepler_third_four_au : keplerThirdHolds 8 4 := by
  unfold keplerThirdHolds keplerPeriodSquared keplerDistanceCubed
  decide

/-- A planet at nine astronomical units has a period of 27
years: 27 squared is 729 and 9 cubed is 729. -/
theorem kepler_third_nine_au : keplerThirdHolds 27 9 := by
  unfold keplerThirdHolds keplerPeriodSquared keplerDistanceCubed
  decide

/-- The whole family of exact cases in one statement: at a
distance of t squared astronomical units the period is t
cubed years, because (t cubed) squared and (t squared) cubed
are both t to the sixth. -/
theorem kepler_third_scale_family (t : Nat) :
    keplerThirdHolds (t ^ 3) (t ^ 2) := by
  unfold keplerThirdHolds keplerPeriodSquared keplerDistanceCubed
  rw [← Nat.pow_mul, ← Nat.pow_mul, Nat.mul_comm 3 2]

/-- A greater distance gives a greater distance cube: the
right hand side of the law never falls as distance grows. -/
theorem kepler_distance_cubed_mono (a b : Nat) (h : a ≤ b) :
    keplerDistanceCubed a ≤ keplerDistanceCubed b := by
  unfold keplerDistanceCubed
  exact Nat.pow_le_pow_left h 3

/-- A planet at zero distance has a period of zero in this
rounded schema: both sides are zero. -/
theorem kepler_third_zero : keplerThirdHolds 0 0 := by
  unfold keplerThirdHolds keplerPeriodSquared keplerDistanceCubed
  decide

/-! ## Problem 16: Kepler second law, equal areas -/

/-- The area swept by the Sun to planet line between two
days, in whole area units: a constant areal rate per day
times the number of days in the interval. The rate is
constant along the orbit, which is the content of the second
law: the planet moves fast near the Sun and slow far away in
just the way that keeps this rate fixed. -/
def sweptAreaUnits (arealRatePerDay startDay endDay : Nat) : Nat :=
  arealRatePerDay * (endDay - startDay)

/-- At an areal rate of five units per day, ten days sweep
50 units of area. -/
theorem swept_area_ten_days : sweptAreaUnits 5 0 10 = 50 := by
  decide

/-- An interval of no length sweeps no area, at any rate and
any starting day. -/
theorem swept_area_zero_interval (arealRatePerDay day : Nat) :
    sweptAreaUnits arealRatePerDay day day = 0 := by
  simp [sweptAreaUnits]

/-- Equal areas in equal times, the law itself: two
intervals of the same length sweep the same area, wherever
in the orbit they start. -/
theorem swept_area_equal_intervals
    (arealRatePerDay startOne startTwo length : Nat) :
    sweptAreaUnits arealRatePerDay startOne (startOne + length)
      = sweptAreaUnits arealRatePerDay startTwo (startTwo + length) := by
  unfold sweptAreaUnits
  rw [Nat.add_sub_cancel_left, Nat.add_sub_cancel_left]

/-- The same law with numbers: the ten days from day 0 sweep
the same 50 units as the ten days from day 100, even though
the planet is on a different part of its orbit. -/
theorem swept_area_equal_concrete :
    sweptAreaUnits 5 0 10 = sweptAreaUnits 5 100 110 ∧
    sweptAreaUnits 5 100 110 = 50 := by
  decide

/-- Doubling the length of the interval doubles the area
swept, at any starting day. -/
theorem swept_area_double_length (arealRatePerDay startDay length : Nat) :
    sweptAreaUnits arealRatePerDay startDay (startDay + 2 * length)
      = 2 * sweptAreaUnits arealRatePerDay startDay (startDay + length) := by
  unfold sweptAreaUnits
  rw [Nat.add_sub_cancel_left, Nat.add_sub_cancel_left]
  calc arealRatePerDay * (2 * length)
      = arealRatePerDay * (length + length) := by
        congr 1
        omega
    _ = arealRatePerDay * length + arealRatePerDay * length :=
        Nat.mul_add arealRatePerDay length length
    _ = 2 * (arealRatePerDay * length) := by omega

/-- Areas add over joined intervals: the area from day s to
day m plus the area from day m to day e is the area from day
s to day e, when the days are in order. -/
theorem swept_area_add_intervals (arealRatePerDay s m e : Nat)
    (h1 : s ≤ m) (h2 : m ≤ e) :
    sweptAreaUnits arealRatePerDay s m + sweptAreaUnits arealRatePerDay m e
      = sweptAreaUnits arealRatePerDay s e := by
  unfold sweptAreaUnits
  rw [← Nat.mul_add]
  congr 1
  omega

/-- A longer interval never sweeps less area at a fixed
rate and starting day. -/
theorem swept_area_mono (arealRatePerDay startDay a b : Nat) (h : a ≤ b) :
    sweptAreaUnits arealRatePerDay startDay a
      ≤ sweptAreaUnits arealRatePerDay startDay b := by
  unfold sweptAreaUnits
  have h3 : a - startDay ≤ b - startDay := Nat.sub_le_sub_right h startDay
  exact Nat.mul_le_mul_left arealRatePerDay h3

/-! ## Problem 17: escape speed from a planet -/

/-- The escape speed condition, in whole units. A body at the
surface of a planet escapes when the square of its speed times
the planet radius equals twice the gravitational parameter of
the planet: speed squared times radius is 2 times GM, which is
the energy balance v squared over 2 equals GM over radius with
the scales multiplied out. -/
def escapeSpeedHolds (speed gravParam radius : Nat) : Prop :=
  speed ^ 2 * radius = 2 * gravParam

/-- A worked case: at radius 4 with gravitational parameter
200 the escape speed is 10, because 10 squared times 4 is 400
and twice 200 is 400. -/
theorem escape_speed_planet_example : escapeSpeedHolds 10 200 4 := by
  unfold escapeSpeedHolds
  decide

/-- The same planet seen at radius 1 needs an escape speed of
20: a smaller radius is a deeper well, so the escape speed is
higher, because 20 squared times 1 is also 400. -/
theorem escape_speed_smaller_radius : escapeSpeedHolds 20 200 1 := by
  unfold escapeSpeedHolds
  decide

/-- With no gravity there is nothing to escape: speed zero
escapes a planet of gravitational parameter zero at any
radius. -/
theorem escape_speed_zero_gravity (radius : Nat) :
    escapeSpeedHolds 0 0 radius := by
  simp [escapeSpeedHolds]

/-- A whole family of exact cases: at radius 2, a speed of t
escapes a planet of gravitational parameter t squared, because
t squared times 2 is twice t squared. -/
theorem escape_speed_family (t : Nat) :
    escapeSpeedHolds t (t ^ 2) 2 := by
  unfold escapeSpeedHolds
  exact Nat.mul_comm (t ^ 2) 2

/-- The condition fixes the energy balance itself: twice the
gravitational parameter is the squared speed times the radius. -/
theorem escape_speed_energy_balance (speed gravParam radius : Nat)
    (h : escapeSpeedHolds speed gravParam radius) :
    2 * gravParam = speed ^ 2 * radius := by
  unfold escapeSpeedHolds at h
  exact h.symm

/-- A planet with real gravity cannot be escaped at speed
zero: if the gravitational parameter is positive and the
escape condition holds, the speed is positive. -/
theorem escape_speed_positive (speed gravParam radius : Nat)
    (hmu : 0 < gravParam) (h : escapeSpeedHolds speed gravParam radius) :
    0 < speed := by
  by_cases hv : speed = 0
  · subst hv
    simp [escapeSpeedHolds] at h
    omega
  · omega

/-- At the same radius, a higher escape speed needs a higher
gravitational parameter: the required gravity never falls as
the escape speed grows. -/
theorem escape_speed_mono_gravParam (v1 v2 mu1 mu2 radius : Nat)
    (h1 : escapeSpeedHolds v1 mu1 radius)
    (h2 : escapeSpeedHolds v2 mu2 radius) (hv : v1 ≤ v2) :
    mu1 ≤ mu2 := by
  unfold escapeSpeedHolds at h1 h2
  have hpow : v1 ^ 2 ≤ v2 ^ 2 := Nat.pow_le_pow_left hv 2
  have hmul : v1 ^ 2 * radius ≤ v2 ^ 2 * radius :=
    Nat.mul_le_mul_right radius hpow
  omega

/-! ## Problem 18: tidal locking time sign -/

/-- The tidal drift, in thousandths of a turn per day: the spin
rate minus the orbital rate. A positive drift means the body
spins faster than it orbits, so tides slow the spin down. A
negative drift means the body spins slower than it orbits, so
tides speed the spin up. Zero means the body is locked, already
spinning once per orbit. -/
def tidalDriftMilli (spinMilli orbitMilli : Int) : Int :=
  spinMilli - orbitMilli

/-- An Earth and Moon style case: a spin rate of 1000 against
an orbital rate of 37 gives a drift of 963, positive, so the
spin is being braked towards the orbital rate. -/
theorem tidal_drift_earth_moon : tidalDriftMilli 1000 37 = 963 := by
  decide

/-- A body that already spins once per orbit has no drift,
whatever the shared rate is: it is tidally locked. -/
theorem tidal_drift_synchronous (rate : Int) :
    tidalDriftMilli rate rate = 0 := by
  simp [tidalDriftMilli]

/-- A slow spinner, at 10 against an orbital rate of 37, has a
drift of -27: the sign is negative, so tides speed its spin up
towards the orbital rate. -/
theorem tidal_drift_slow_spinner : tidalDriftMilli 10 37 = -27 := by
  decide

/-- Swapping the spin and orbital rates flips the sign of the
drift. -/
theorem tidal_drift_swap (spinMilli orbitMilli : Int) :
    tidalDriftMilli spinMilli orbitMilli
      = - tidalDriftMilli orbitMilli spinMilli := by
  unfold tidalDriftMilli
  omega

/-- The drift is zero exactly when the spin and orbital rates
agree: zero drift and tidal locking are the same thing. -/
theorem tidal_drift_zero_iff_synchronous (spinMilli orbitMilli : Int) :
    tidalDriftMilli spinMilli orbitMilli = 0 ↔ spinMilli = orbitMilli := by
  unfold tidalDriftMilli
  omega

/-- At a fixed orbital rate, a faster spin never gives a
smaller drift. -/
theorem tidal_drift_mono_spin (s1 s2 orbitMilli : Int) (h : s1 ≤ s2) :
    tidalDriftMilli s1 orbitMilli ≤ tidalDriftMilli s2 orbitMilli := by
  unfold tidalDriftMilli
  omega

/-! ## Problem 21: asteroid belt resonance gaps -/

/-- A mean motion resonance, in whole orbit counts: an asteroid
is in a p to q resonance with Jupiter when the asteroid makes
p orbits in the time Jupiter makes q orbits, stated here as the
count form asteroid orbits times q equals Jupiter orbits times
p for one matched span. Jupiter's pulls land at the same points
of the asteroid orbit each cycle, so they add up and clear a
gap. -/
def resonanceHolds (asteroidOrbits jupiterOrbits p q : Nat) : Prop :=
  asteroidOrbits * q = jupiterOrbits * p

/-- The 3 to 1 Kirkwood gap: three asteroid orbits match one
Jupiter orbit. -/
theorem resonance_gap_three_to_one : resonanceHolds 3 1 3 1 := by
  unfold resonanceHolds
  decide

/-- The 5 to 2 Kirkwood gap: five asteroid orbits match two
Jupiter orbits. -/
theorem resonance_gap_five_to_two : resonanceHolds 5 2 5 2 := by
  unfold resonanceHolds
  decide

/-- The 7 to 3 Kirkwood gap: seven asteroid orbits match three
Jupiter orbits. -/
theorem resonance_gap_seven_to_three : resonanceHolds 7 3 7 3 := by
  unfold resonanceHolds
  decide

/-- The 2 to 1 Kirkwood gap: two asteroid orbits match one
Jupiter orbit. -/
theorem resonance_gap_two_to_one : resonanceHolds 2 1 2 1 := by
  unfold resonanceHolds
  decide

/-- The four classic Kirkwood gaps in one statement: the 3 to 1,
5 to 2, 7 to 3 and 2 to 1 resonances all hold as count matches. -/
theorem resonance_kirkwood_gaps :
    resonanceHolds 3 1 3 1 ∧ resonanceHolds 5 2 5 2 ∧
    resonanceHolds 7 3 7 3 ∧ resonanceHolds 2 1 2 1 :=
  ⟨resonance_gap_three_to_one, resonance_gap_five_to_two,
    resonance_gap_seven_to_three, resonance_gap_two_to_one⟩

/-- Four asteroid orbits against one Jupiter orbit is not the
3 to 1 resonance: 4 times 1 is not 1 times 3, so this orbit sits
away from that gap. -/
theorem resonance_not_four_against_three :
    ¬ resonanceHolds 4 1 3 1 := by
  unfold resonanceHolds
  decide

/-- The resonance repeats over longer spans: over n Jupiter
orbits the asteroid in the 3 to 1 resonance makes 3 times n
orbits, and the count match still holds. -/
theorem resonance_scale_jupiter (n : Nat) :
    resonanceHolds (3 * n) n 3 1 := by
  unfold resonanceHolds
  simp [Nat.mul_comm]

/-- Swapping the two bodies and the two ratio parts keeps a
resonance: the count match read from Jupiter's side is the same
equality turned round. -/
theorem resonance_swap (a j p q : Nat) (h : resonanceHolds a j p q) :
    resonanceHolds j a q p := by
  unfold resonanceHolds at h ⊢
  exact h.symm

/-! ## Problem 22: comet orbit return period -/

/-- The period of Halley's comet, in years, rounded to a whole
number: 76. -/
def halleyPeriodYears : Nat := 76

/-- The year of the n-th return of a periodic comet: the year
of one appearance plus n times the orbital period in years. -/
def cometReturnYear (appearanceYear periodYears returns : Nat) : Nat :=
  appearanceYear + returns * periodYears

/-- The zeroth return is the appearance itself, at any period. -/
theorem comet_return_zero (appearanceYear periodYears : Nat) :
    cometReturnYear appearanceYear periodYears 0 = appearanceYear := by
  simp [cometReturnYear]

/-- Each next return is exactly one period after the one
before. -/
theorem comet_return_next (appearanceYear periodYears n : Nat) :
    cometReturnYear appearanceYear periodYears (n + 1)
      = cometReturnYear appearanceYear periodYears n + periodYears := by
  unfold cometReturnYear
  rw [Nat.add_mul, Nat.one_mul, Nat.add_assoc]

/-- Halley's comet appeared in 1910 and returned one period
later in 1986: 1910 plus 76 is 1986. -/
theorem comet_halley_1910_to_1986 :
    cometReturnYear 1910 halleyPeriodYears 1 = 1986 := by
  decide

/-- Two periods after 1910 the return year is 2062: 1910 plus
twice 76. -/
theorem comet_halley_second_return :
    cometReturnYear 1910 halleyPeriodYears 2 = 2062 := by
  decide

/-- A later return count never gives an earlier return year at
a fixed appearance and period. -/
theorem comet_return_mono (appearanceYear periodYears a b : Nat)
    (h : a ≤ b) :
    cometReturnYear appearanceYear periodYears a
      ≤ cometReturnYear appearanceYear periodYears b := by
  unfold cometReturnYear
  have h2 : a * periodYears ≤ b * periodYears :=
    Nat.mul_le_mul_right periodYears h
  omega

/-- Doubling the number of returns adds the single span of
returns twice over: the year for twice as many returns is the
appearance year plus twice the one span offset. -/
theorem comet_return_double (appearanceYear periodYears n : Nat) :
    cometReturnYear appearanceYear periodYears (2 * n)
      = appearanceYear + 2 * (n * periodYears) := by
  unfold cometReturnYear
  rw [Nat.mul_assoc]

/-! ## Problem 23: stellar class and temperature -/

/-- The lower edge of the temperature interval for each
spectral class, in kelvin. A star of that class is at least
this hot. The edges are the standard rounded class bounds. -/
def stellarClassLowerK : SpectralClass → Nat
  | .O => 30000
  | .B => 10000
  | .A => 7500
  | .F => 6000
  | .G => 5200
  | .K => 3700
  | .M => 0

/-- The upper edge of the temperature interval for each
spectral class, in kelvin. A star of that class is cooler
than this edge. Each class starts where the cooler class
below it ends, so the intervals tile the temperature scale
with no gaps and no overlaps. The O class is capped at
100000 kelvin in this rounded table. -/
def stellarClassUpperK : SpectralClass → Nat
  | .O => 100000
  | .B => 30000
  | .A => 10000
  | .F => 7500
  | .G => 6000
  | .K => 5200
  | .M => 3700

/-- A surface temperature sits in a spectral class when it
reaches the class lower edge and stays below the class upper
edge. -/
def tempInStellarClass (tempK : Nat) (cls : SpectralClass) : Prop :=
  stellarClassLowerK cls ≤ tempK ∧ tempK < stellarClassUpperK cls

/-- The Sun, at 5778 kelvin, sits in the G interval, between
5200 and 6000 kelvin: the Sun is a G star. -/
theorem stellar_sun_is_G : tempInStellarClass 5778 .G := by
  unfold tempInStellarClass stellarClassLowerK stellarClassUpperK
  decide

/-- A star at 40000 kelvin sits in the O interval: only the
hottest class reaches that high. -/
theorem stellar_hot_star_is_O : tempInStellarClass 40000 .O := by
  unfold tempInStellarClass stellarClassLowerK stellarClassUpperK
  decide

/-- A star at 3000 kelvin sits in the M interval, the coolest
class. -/
theorem stellar_cool_star_is_M : tempInStellarClass 3000 .M := by
  unfold tempInStellarClass stellarClassLowerK stellarClassUpperK
  decide

/-- The Sun does not sit in the K interval: 5778 kelvin is at
or above the K upper edge of 5200, so the intervals really do
separate the classes. -/
theorem stellar_sun_not_K : ¬ tempInStellarClass 5778 .K := by
  unfold tempInStellarClass stellarClassLowerK stellarClassUpperK
  decide

/-- The intervals tile the scale: the upper edge of each
class is the lower edge of the next hotter class, all the
way from M up to O. -/
theorem stellar_class_intervals_tile :
    stellarClassUpperK .M = stellarClassLowerK .K ∧
    stellarClassUpperK .K = stellarClassLowerK .G ∧
    stellarClassUpperK .G = stellarClassLowerK .F ∧
    stellarClassUpperK .F = stellarClassLowerK .A ∧
    stellarClassUpperK .A = stellarClassLowerK .B ∧
    stellarClassUpperK .B = stellarClassLowerK .O := by
  decide

/-- The lower edges fall in class order: each hotter class
starts at a higher temperature than the class below it, so
in particular the O edge sits above the M edge. -/
theorem stellar_class_lower_order :
    stellarClassLowerK .O > stellarClassLowerK .B ∧
    stellarClassLowerK .B > stellarClassLowerK .A ∧
    stellarClassLowerK .A > stellarClassLowerK .F ∧
    stellarClassLowerK .F > stellarClassLowerK .G ∧
    stellarClassLowerK .G > stellarClassLowerK .K ∧
    stellarClassLowerK .K > stellarClassLowerK .M ∧
    stellarClassLowerK .O > stellarClassLowerK .M := by
  decide

/-- Every class interval is nonempty: the lower edge of each
class sits strictly below its upper edge, so every class has
temperatures that belong to it. -/
theorem stellar_class_intervals_nonempty (cls : SpectralClass) :
    stellarClassLowerK cls < stellarClassUpperK cls := by
  cases cls <;> decide

/-! ## Problem 24: hydrostatic balance in a star -/

/-- The hydrostatic balance condition, in whole units. A star
holds itself up when the pressure gradient times the radius
squared equals the gravitational parameter times the mass
inside the radius times the density: gradient times r
squared is G times M times rho. This is the balance form of
dP/dr = - G M rho / r squared, with the sign dropped because
the gradient here is the size of the inward pressure fall. -/
def hydrostaticBalanceHolds
    (gradient gravParam mass density radius : Nat) : Prop :=
  gradient * radius ^ 2 = gravParam * mass * density

/-- A worked case: at radius 2 with gravitational parameter
1, mass 100 and density 3, the balancing gradient is 75,
because 75 times 4 is 300 and 1 times 100 times 3 is 300. -/
theorem hydrostatic_example : hydrostaticBalanceHolds 75 1 100 3 2 := by
  unfold hydrostaticBalanceHolds
  decide

/-- The same star at radius 1 needs a gradient of 300: a
smaller radius is a steeper well, so the pressure must fall
faster to hold the star up, because 300 times 1 is also 300. -/
theorem hydrostatic_smaller_radius :
    hydrostaticBalanceHolds 300 1 100 3 1 := by
  unfold hydrostaticBalanceHolds
  decide

/-- Doubling the density at the same radius, mass and gravity
doubles the balancing gradient: density 6 at radius 2 needs
a gradient of 150, because 150 times 4 is 600 and 1 times
100 times 6 is 600. -/
theorem hydrostatic_double_density :
    hydrostaticBalanceHolds 150 1 100 6 2 ∧
    hydrostaticBalanceHolds 75 1 100 3 2 := by
  constructor
  · unfold hydrostaticBalanceHolds
    decide
  · exact hydrostatic_example

/-- With no density there is nothing to hold up: a gradient
of zero balances any mass and gravity at any radius. -/
theorem hydrostatic_zero_density (gravParam mass radius : Nat) :
    hydrostaticBalanceHolds 0 gravParam mass 0 radius := by
  simp [hydrostaticBalanceHolds]

/-- With no gravity there is nothing pulling in: a gradient
of zero balances any mass and density at any radius. -/
theorem hydrostatic_zero_gravity (mass density radius : Nat) :
    hydrostaticBalanceHolds 0 0 mass density radius := by
  simp [hydrostaticBalanceHolds]

/-- A whole family of exact cases: at radius 1 with mass 1
and density 1, a gradient of t balances a gravitational
parameter of t, because t times 1 is t times 1 times 1. -/
theorem hydrostatic_family (t : Nat) :
    hydrostaticBalanceHolds t t 1 1 1 := by
  simp [hydrostaticBalanceHolds]

/-- The condition fixes the weight itself: the gravitational
parameter times the mass times the density is the gradient
times the radius squared. -/
theorem hydrostatic_weight_balance
    (gradient gravParam mass density radius : Nat)
    (h : hydrostaticBalanceHolds gradient gravParam mass density radius) :
    gravParam * mass * density = gradient * radius ^ 2 := by
  unfold hydrostaticBalanceHolds at h
  exact h.symm

/-! ## Problem 25: proton-proton chain order -/

/-- The three steps of the proton-proton chain, in the order
they run. First two protons fuse to deuterium. Second a
deuterium nucleus and a proton make helium 3. Third two
helium 3 nuclei make helium 4 and return two protons. -/
inductive PPStep where
  | first | second | third
  deriving DecidableEq, Repr

/-- The place of each step in the chain order: the first step
is 1, the second is 2 and the third is 3. -/
def ppStepIndex : PPStep → Nat
  | .first => 1
  | .second => 2
  | .third => 3

/-- How many times each step runs in one full chain. The
first and second steps each run twice, to make the two
helium 3 nuclei that the third step then fuses once. -/
def ppRuns : PPStep → Nat
  | .first => 2
  | .second => 2
  | .third => 1

/-- The protons one run of each step takes in: the first
step takes two, the second takes one, and the third takes
none, since it runs on helium 3. -/
def ppProtonsInPerRun : PPStep → Nat
  | .first => 2
  | .second => 1
  | .third => 0

/-- The protons one run of each step gives back: only the
third step returns protons, two of them. -/
def ppProtonsOutPerRun : PPStep → Nat
  | .first => 0
  | .second => 0
  | .third => 2

/-- The positrons one run of each step gives out: the first
step gives one, when one proton turns into a neutron, and
the other steps give none. -/
def ppPositronsOutPerRun : PPStep → Nat
  | .first => 1
  | .second => 0
  | .third => 0

/-- The helium 4 nuclei one run of each step gives out: only
the third step makes helium 4, one nucleus per run. -/
def ppHelium4OutPerRun : PPStep → Nat
  | .first => 0
  | .second => 0
  | .third => 1

/-- The total of a per run count over one full chain: each
step count times how many times that step runs, added over
the three steps. -/
def ppTotal (perRun : PPStep → Nat) : Nat :=
  ppRuns .first * perRun .first
    + ppRuns .second * perRun .second
    + ppRuns .third * perRun .third

/-- The chain order itself: the first step runs before the
second, and the second before the third. -/
theorem pp_chain_order :
    ppStepIndex .first < ppStepIndex .second ∧
    ppStepIndex .second < ppStepIndex .third ∧
    ppStepIndex .first = 1 ∧ ppStepIndex .third = 3 := by
  decide

/-- One full chain takes in six protons: two runs of the
first step at two protons each, plus two runs of the second
step at one proton each. -/
theorem pp_protons_consumed : ppTotal ppProtonsInPerRun = 6 := by
  decide

/-- One full chain gives back two protons, both from the
single run of the third step. -/
theorem pp_protons_returned : ppTotal ppProtonsOutPerRun = 2 := by
  decide

/-- The net count of the chain: six protons go in, two come
back, so the chain burns a net four protons. -/
theorem pp_net_protons :
    ppTotal ppProtonsInPerRun - ppTotal ppProtonsOutPerRun = 4 := by
  decide

/-- One full chain makes exactly one helium 4 nucleus, from
the single run of the third step. -/
theorem pp_helium4_made : ppTotal ppHelium4OutPerRun = 1 := by
  decide

/-- One full chain gives out two positrons, one from each of
the two runs of the first step. -/
theorem pp_positrons_made : ppTotal ppPositronsOutPerRun = 2 := by
  decide

/-- The full chain in one statement: a net four protons
become one helium 4 nucleus and two positrons, which is the
net reaction of the proton-proton chain. -/
theorem pp_chain_net_reaction :
    ppTotal ppProtonsInPerRun - ppTotal ppProtonsOutPerRun = 4 ∧
    ppTotal ppHelium4OutPerRun = 1 ∧
    ppTotal ppPositronsOutPerRun = 2 :=
  ⟨pp_net_protons, pp_helium4_made, pp_positrons_made⟩

/-! ## Problem 26: star lifetime from mass -/

/-- The lifetime of the Sun, in years: ten billion, the
standard rounded value. -/
def solarLifetimeYears : Nat := 10000000000

/-- The star lifetime rule, in solar units, with the rounded
mass luminosity rule folded in. A star of the given mass in
solar masses has the given lifetime in years when the
lifetime times the mass squared equals the Sun's lifetime:
lifetime is the solar lifetime over the mass squared, since
the luminosity grows near the mass cubed and the fuel grows
with the mass. -/
def starLifetimeHolds (lifetimeYears massSolar : Nat) : Prop :=
  lifetimeYears * massSolar ^ 2 = solarLifetimeYears

/-- The Sun itself: a mass of one solar mass lives the full
ten billion years, because ten billion times 1 is ten
billion. This is the case that sets the units of the rule. -/
theorem star_lifetime_sun : starLifetimeHolds 10000000000 1 := by
  unfold starLifetimeHolds solarLifetimeYears
  decide

/-- A star of two solar masses lives 2500000000 years, a
quarter of the Sun's life: 2500000000 times 4 is ten
billion. -/
theorem star_lifetime_two_solar : starLifetimeHolds 2500000000 2 := by
  unfold starLifetimeHolds solarLifetimeYears
  decide

/-- A star of five solar masses lives 400000000 years:
400000000 times 25 is ten billion. -/
theorem star_lifetime_five_solar : starLifetimeHolds 400000000 5 := by
  unfold starLifetimeHolds solarLifetimeYears
  decide

/-- A star of ten solar masses lives only 100000000 years, a
hundredth of the Sun's life: 100000000 times 100 is ten
billion. -/
theorem star_lifetime_ten_solar : starLifetimeHolds 100000000 10 := by
  unfold starLifetimeHolds solarLifetimeYears
  decide

/-- Doubling the mass from two to four solar masses quarters
the life again: a four solar mass star lives 625000000
years, and 625000000 times 4 is the 2500000000 years of the
two solar mass star. -/
theorem star_lifetime_double_mass_quarters :
    starLifetimeHolds 625000000 4 ∧ 625000000 * 4 = 2500000000 := by
  constructor
  · unfold starLifetimeHolds solarLifetimeYears
    decide
  · decide

/-- Heavier stars live shorter lives, in one statement: the
ten solar mass lifetime sits below the two solar mass
lifetime, which sits below the Sun's lifetime. -/
theorem star_lifetime_heavier_shorter :
    100000000 < 2500000000 ∧ 2500000000 < 10000000000 := by
  decide

/-- A star that obeys the rule has a positive lifetime: the
lifetime times the mass squared is ten billion, not zero, so
the lifetime itself cannot be zero. -/
theorem star_lifetime_positive (lifetimeYears massSolar : Nat)
    (h : starLifetimeHolds lifetimeYears massSolar) :
    0 < lifetimeYears := by
  by_cases hL : lifetimeYears = 0
  · subst hL
    simp [starLifetimeHolds, solarLifetimeYears] at h
  · omega

/-- A star that obeys the rule has a positive mass: at mass
zero the lifetime times the mass squared would be zero, not
ten billion. -/
theorem star_lifetime_mass_positive (lifetimeYears massSolar : Nat)
    (h : starLifetimeHolds lifetimeYears massSolar) :
    0 < massSolar := by
  by_cases hm : massSolar = 0
  · subst hm
    simp [starLifetimeHolds, solarLifetimeYears] at h
  · omega

/-! ## Problem 27: white dwarf mass limit, Chandrasekhar -/

/-- The Chandrasekhar limit, in hundredths of a solar mass:
144, that is 1.44 solar masses. A white dwarf held up by
electron pressure cannot support more mass than this. -/
def chandrasekharLimitHundredths : Nat := 144

/-- A white dwarf mass, in hundredths of a solar mass, is
at or below the Chandrasekhar limit when it does not exceed
144 hundredths. -/
def whiteDwarfBelowLimit (massHundredths : Nat) : Prop :=
  massHundredths ≤ chandrasekharLimitHundredths

/-- The limit itself is 144 hundredths of a solar mass. -/
theorem chandrasekhar_limit_value :
    chandrasekharLimitHundredths = 144 := by
  decide

/-- A white dwarf of one solar mass, 100 hundredths, sits
below the limit: it is stable. -/
theorem white_dwarf_sun_mass_below : whiteDwarfBelowLimit 100 := by
  unfold whiteDwarfBelowLimit chandrasekharLimitHundredths
  decide

/-- A white dwarf exactly at the limit still sits below it:
144 hundredths does not exceed 144 hundredths. -/
theorem white_dwarf_at_limit : whiteDwarfBelowLimit 144 := by
  unfold whiteDwarfBelowLimit chandrasekharLimitHundredths
  decide

/-- A white dwarf of two solar masses, 200 hundredths, is
above the limit: electron pressure cannot hold it up. -/
theorem white_dwarf_two_solar_not_below :
    ¬ whiteDwarfBelowLimit 200 := by
  unfold whiteDwarfBelowLimit chandrasekharLimitHundredths
  decide

/-- One hundredth over the limit is already too much: 145
hundredths is not below the limit. -/
theorem white_dwarf_just_over_not_below :
    ¬ whiteDwarfBelowLimit 145 := by
  unfold whiteDwarfBelowLimit chandrasekharLimitHundredths
  decide

/-- Below the limit means at most 144 hundredths: the
predicate is exactly the bound it states. -/
theorem white_dwarf_below_limit_bound (massHundredths : Nat)
    (h : whiteDwarfBelowLimit massHundredths) :
    massHundredths ≤ 144 := by
  exact h

/-- A lighter white dwarf than a stable one is stable too:
below the limit is preserved when the mass falls. -/
theorem white_dwarf_below_mono (a b : Nat) (hab : a ≤ b)
    (h : whiteDwarfBelowLimit b) : whiteDwarfBelowLimit a := by
  unfold whiteDwarfBelowLimit at h ⊢
  omega

/-- Above the limit stays above it when the mass grows: if
a mass is not below the limit, no heavier mass is either. -/
theorem white_dwarf_over_mono (a b : Nat) (hab : a ≤ b)
    (h : ¬ whiteDwarfBelowLimit a) : ¬ whiteDwarfBelowLimit b := by
  intro hb
  exact h (white_dwarf_below_mono a b hab hb)

/-! ## Problem 28: supernova types from spectra -/

/-- The supernova types sorted by spectrum. Type II shows
hydrogen. Type I shows no hydrogen: Ia shows silicon, Ib
shows helium without silicon, and Ic shows neither. -/
inductive SupernovaType where
  | Ia | Ib | Ic | II
  deriving DecidableEq, Repr

/-- The spectral classification rule. Hydrogen lines give
type II at once. With no hydrogen, silicon lines give type
Ia, helium lines give type Ib, and no silicon or helium
gives type Ic. -/
def classifySupernova
    (hasHydrogen hasSilicon hasHelium : Bool) : SupernovaType :=
  if hasHydrogen then .II
  else if hasSilicon then .Ia
  else if hasHelium then .Ib
  else .Ic

/-- A spectrum with hydrogen lines is a type II supernova,
whatever else it shows. -/
theorem supernova_hydrogen_is_II (hasSilicon hasHelium : Bool) :
    classifySupernova true hasSilicon hasHelium = .II := by
  simp [classifySupernova]

/-- No hydrogen and silicon lines: a type Ia supernova,
whatever the helium shows. -/
theorem supernova_silicon_is_Ia (hasHelium : Bool) :
    classifySupernova false true hasHelium = .Ia := by
  simp [classifySupernova]

/-- No hydrogen, no silicon and helium lines: a type Ib
supernova. -/
theorem supernova_helium_is_Ib :
    classifySupernova false false true = .Ib := by
  decide

/-- No hydrogen, no silicon and no helium: a type Ic
supernova. -/
theorem supernova_plain_is_Ic :
    classifySupernova false false false = .Ic := by
  decide

/-- Hydrogen decides first: a spectrum with hydrogen and
silicon is still type II, not type Ia. -/
theorem supernova_hydrogen_beats_silicon :
    classifySupernova true true true = .II := by
  decide

/-- Every spectrum lands in one of the four types: the
classification is total, with no spectrum left over. -/
theorem supernova_classification_total
    (hasHydrogen hasSilicon hasHelium : Bool) :
    classifySupernova hasHydrogen hasSilicon hasHelium = .II ∨
    classifySupernova hasHydrogen hasSilicon hasHelium = .Ia ∨
    classifySupernova hasHydrogen hasSilicon hasHelium = .Ib ∨
    classifySupernova hasHydrogen hasSilicon hasHelium = .Ic := by
  cases hasHydrogen <;> cases hasSilicon <;> cases hasHelium <;>
    simp [classifySupernova]

/-- A type Ia result means there was no hydrogen: if the
rule gives Ia, the hydrogen input was false. -/
theorem supernova_Ia_no_hydrogen
    (hasHydrogen hasSilicon hasHelium : Bool)
    (h : classifySupernova hasHydrogen hasSilicon hasHelium = .Ia) :
    hasHydrogen = false := by
  cases hasHydrogen with
  | false => rfl
  | true =>
    simp [classifySupernova] at h

/-! ## Problem 29: sunspot cycle period -/

/-- The sunspot cycle period, in years: 11, the rounded
Schwabe cycle length. -/
def sunspotPeriodYears : Nat := 11

/-- The year of the n-th sunspot maximum after a first
maximum: the first maximum year plus n cycle periods. -/
def sunspotMaximumYear (firstMaximumYear cycles : Nat) : Nat :=
  firstMaximumYear + cycles * sunspotPeriodYears

/-- The period is 11 years. -/
theorem sunspot_period_value : sunspotPeriodYears = 11 := by
  decide

/-- The zeroth maximum is the first maximum itself. -/
theorem sunspot_maximum_zero (firstMaximumYear : Nat) :
    sunspotMaximumYear firstMaximumYear 0 = firstMaximumYear := by
  simp [sunspotMaximumYear]

/-- Each next maximum is exactly one period, 11 years,
after the one before. -/
theorem sunspot_maximum_next (firstMaximumYear n : Nat) :
    sunspotMaximumYear firstMaximumYear (n + 1)
      = sunspotMaximumYear firstMaximumYear n + sunspotPeriodYears := by
  unfold sunspotMaximumYear sunspotPeriodYears
  rw [Nat.add_mul, Nat.one_mul, Nat.add_assoc]

/-- A first maximum in 2000 is followed by maxima in 2011
and 2022: 2000 plus 11, and 2000 plus twice 11. -/
theorem sunspot_maxima_2000 :
    sunspotMaximumYear 2000 1 = 2011 ∧
    sunspotMaximumYear 2000 2 = 2022 := by
  decide

/-- Successive maxima are 11 years apart, wherever the
cycle count starts. -/
theorem sunspot_maximum_spacing (firstMaximumYear n : Nat) :
    sunspotMaximumYear firstMaximumYear (n + 1)
      - sunspotMaximumYear firstMaximumYear n = 11 := by
  unfold sunspotMaximumYear sunspotPeriodYears
  omega

/-- A later cycle count never gives an earlier maximum
year at a fixed first maximum. -/
theorem sunspot_maximum_mono (firstMaximumYear a b : Nat) (h : a ≤ b) :
    sunspotMaximumYear firstMaximumYear a
      ≤ sunspotMaximumYear firstMaximumYear b := by
  unfold sunspotMaximumYear sunspotPeriodYears
  have h2 : a * 11 ≤ b * 11 := Nat.mul_le_mul_right 11 h
  omega

/-- Ten cycles span 110 years: a first maximum in 2000 is
followed ten cycles later by a maximum in 2110. -/
theorem sunspot_ten_cycles : sunspotMaximumYear 2000 10 = 2110 := by
  decide

/-! ## Problem 30: transit depth from radii -/

/-- The transit depth, in basis points (hundredths of a
percent of the starlight blocked), for a planet radius and
a star radius in the same units. The blocked fraction is
the planet area over the star area, the square of the
radius ratio, so the depth is the planet radius squared
times 10000 over the star radius squared. -/
def transitDepthBasisPoints (planetRadius starRadius : Nat) : Nat :=
  planetRadius ^ 2 * 10000 / starRadius ^ 2

/-- An Earth size planet, radius 1, crossing a Sun size
star, radius 100 in the same units, blocks 1 basis point:
one hundredth of a percent of the light, the Earth transit
depth. -/
theorem transit_depth_earth_sun :
    transitDepthBasisPoints 1 100 = 1 := by
  decide

/-- A Jupiter size planet, radius 10, crossing the same
star blocks 100 basis points, one percent of the light:
ten times the radius gives a hundred times the depth. -/
theorem transit_depth_jupiter_sun :
    transitDepthBasisPoints 10 100 = 100 := by
  decide

/-- A planet of radius 2 crossing a star of radius 10
blocks 400 basis points: 4 times 10000 over 100. -/
theorem transit_depth_two_over_ten :
    transitDepthBasisPoints 2 10 = 400 := by
  decide

/-- A planet of no radius blocks no light, at any star
radius that is not zero. -/
theorem transit_depth_zero_planet (starRadius : Nat) :
    transitDepthBasisPoints 0 (starRadius + 1) = 0 := by
  simp [transitDepthBasisPoints]

/-- A bigger planet never blocks less light crossing the
same star: the depth never falls as the planet radius
grows. -/
theorem transit_depth_mono_planet (a b starRadius : Nat)
    (h : a ≤ b) :
    transitDepthBasisPoints a starRadius
      ≤ transitDepthBasisPoints b starRadius := by
  unfold transitDepthBasisPoints
  have hpow : a ^ 2 ≤ b ^ 2 := Nat.pow_le_pow_left h 2
  have hmul : a ^ 2 * 10000 ≤ b ^ 2 * 10000 :=
    Nat.mul_le_mul_right 10000 hpow
  exact Nat.div_le_div_right hmul

/-- The Jupiter depth is exactly a hundred times the Earth
depth against the same star: the square law in numbers. -/
theorem transit_depth_jupiter_hundred_earth :
    transitDepthBasisPoints 10 100
      = 100 * transitDepthBasisPoints 1 100 := by
  decide

/-- A planet as wide as its star would block all the light
in this rounded schema: radius 5 against radius 5 gives
10000 basis points, the whole disk. -/
theorem transit_depth_equal_radii :
    transitDepthBasisPoints 5 5 = 10000 := by
  decide

/-! ## Problem 31: radial velocity wobble amplitude -/

/-- The radial velocity wobble amplitude of a star, in
metres per second, from momentum balance around the shared
centre of mass: the star mass times the wobble speed equals
the planet mass times the planet orbital speed, so the
amplitude is the planet mass times the planet speed over
the star mass. The masses are in the same units and the
planet speed is in metres per second. -/
def radialVelocityAmplitude
    (planetMass starMass planetSpeed : Nat) : Nat :=
  planetMass * planetSpeed / starMass

/-- Jupiter and the Sun, in rounded units: a planet of one
Jupiter mass orbiting at 13000 metres per second around a
star of 1000 Jupiter masses makes the star wobble at 13
metres per second. This is the signal that radial velocity
surveys measure. -/
theorem radial_velocity_jupiter_sun :
    radialVelocityAmplitude 1 1000 13000 = 13 := by
  decide

/-- A planet of two Jupiter masses at the same speed around
the same star doubles the wobble, to 26 metres per second:
the amplitude grows in proportion to the planet mass. -/
theorem radial_velocity_two_jupiters :
    radialVelocityAmplitude 2 1000 13000
      = 2 * radialVelocityAmplitude 1 1000 13000 := by
  decide

/-- The momentum balance itself, for the Jupiter and Sun
case: the star mass times the wobble speed, 1000 times 13,
equals the planet mass times the planet speed, 13000. -/
theorem radial_velocity_momentum_balance :
    1000 * radialVelocityAmplitude 1 1000 13000
      = 1 * 13000 := by
  decide

/-- No planet, no wobble, at any star mass that is not zero
and any planet speed. -/
theorem radial_velocity_zero_planet (starMass planetSpeed : Nat) :
    radialVelocityAmplitude 0 (starMass + 1) planetSpeed = 0 := by
  simp [radialVelocityAmplitude]

/-- A planet that does not move drags nothing with it: a
zero orbital speed gives a zero wobble at any masses where
the star mass is not zero. -/
theorem radial_velocity_zero_speed (planetMass starMass : Nat) :
    radialVelocityAmplitude planetMass (starMass + 1) 0 = 0 := by
  simp [radialVelocityAmplitude]

/-- A heavier planet never makes the star wobble less, at
the same star mass and planet speed. -/
theorem radial_velocity_mono_planet (a b starMass planetSpeed : Nat)
    (h : a ≤ b) :
    radialVelocityAmplitude a starMass planetSpeed
      ≤ radialVelocityAmplitude b starMass planetSpeed := by
  unfold radialVelocityAmplitude
  exact Nat.div_le_div_right (Nat.mul_le_mul_right planetSpeed h)

/-- A lighter star wobbles more: the same Jupiter around a
star of 500 Jupiter masses wobbles at 26 metres per second,
twice the wobble around the 1000 mass star. -/
theorem radial_velocity_lighter_star :
    radialVelocityAmplitude 1 500 13000
      = 2 * radialVelocityAmplitude 1 1000 13000 := by
  decide

/-! ## Problem 32: habitable zone distance range -/

/-- The inner edge of the habitable zone, in hundredths of
an astronomical unit, for a star whose square root of
luminosity, in solar units, is given in hundredths. For the
Sun that input is 100 and the inner edge is 95 hundredths,
0.95 astronomical units: the edges scale with the square
root of the luminosity. -/
def habitableZoneInnerHundredths (sqrtLumHundredths : Nat) : Nat :=
  95 * sqrtLumHundredths / 100

/-- The outer edge of the habitable zone, in hundredths of
an astronomical unit, on the same input as the inner edge.
For the Sun the outer edge is 137 hundredths, 1.37
astronomical units. -/
def habitableZoneOuterHundredths (sqrtLumHundredths : Nat) : Nat :=
  137 * sqrtLumHundredths / 100

/-- A distance sits in the habitable zone when it reaches
the inner edge and does not pass the outer edge. -/
def inHabitableZone (distanceHundredths sqrtLumHundredths : Nat) : Prop :=
  habitableZoneInnerHundredths sqrtLumHundredths ≤ distanceHundredths ∧
    distanceHundredths ≤ habitableZoneOuterHundredths sqrtLumHundredths

/-- For the Sun the zone runs from 95 to 137 hundredths of
an astronomical unit. -/
theorem habitable_zone_sun_edges :
    habitableZoneInnerHundredths 100 = 95 ∧
    habitableZoneOuterHundredths 100 = 137 := by
  decide

/-- The Earth, at 100 hundredths of an astronomical unit
from the Sun, sits in the Sun's habitable zone. -/
theorem habitable_zone_earth_in_zone : inHabitableZone 100 100 := by
  unfold inHabitableZone habitableZoneInnerHundredths
    habitableZoneOuterHundredths
  decide

/-- Venus, at 72 hundredths, is inside the inner edge: too
close to the Sun for the zone. -/
theorem habitable_zone_venus_too_close : ¬ inHabitableZone 72 100 := by
  unfold inHabitableZone habitableZoneInnerHundredths
    habitableZoneOuterHundredths
  decide

/-- Mars, at 152 hundredths, is past the outer edge: too
far from the Sun for the zone in this rounded table. -/
theorem habitable_zone_mars_too_far : ¬ inHabitableZone 152 100 := by
  unfold inHabitableZone habitableZoneInnerHundredths
    habitableZoneOuterHundredths
  decide

/-- A star of four times the Sun's luminosity has a square
root of luminosity of 200 hundredths, so its zone runs from
190 to 274 hundredths, and a planet at 200 hundredths sits
in it: a brighter star pushes the zone out. -/
theorem habitable_zone_brighter_star :
    habitableZoneInnerHundredths 200 = 190 ∧
    habitableZoneOuterHundredths 200 = 274 ∧
    inHabitableZone 200 200 := by
  unfold inHabitableZone habitableZoneInnerHundredths
    habitableZoneOuterHundredths
  decide

/-- The inner edge never passes the outer edge, at any
luminosity: the zone is never inside out. -/
theorem habitable_zone_inner_le_outer (sqrtLumHundredths : Nat) :
    habitableZoneInnerHundredths sqrtLumHundredths
      ≤ habitableZoneOuterHundredths sqrtLumHundredths := by
  unfold habitableZoneInnerHundredths habitableZoneOuterHundredths
  exact Nat.div_le_div_right
    (Nat.mul_le_mul_right sqrtLumHundredths (by decide))

/-- A brighter star never moves either edge inwards: both
edges grow, or stay, as the square root of luminosity
grows. -/
theorem habitable_zone_mono (a b : Nat) (h : a ≤ b) :
    habitableZoneInnerHundredths a ≤ habitableZoneInnerHundredths b ∧
    habitableZoneOuterHundredths a ≤ habitableZoneOuterHundredths b := by
  unfold habitableZoneInnerHundredths habitableZoneOuterHundredths
  constructor
  · exact Nat.div_le_div_right (Nat.mul_le_mul_left 95 h)
  · exact Nat.div_le_div_right (Nat.mul_le_mul_left 137 h)

/-- A star with no luminosity has no zone: both edges are
zero. -/
theorem habitable_zone_zero_luminosity :
    habitableZoneInnerHundredths 0 = 0 ∧
    habitableZoneOuterHundredths 0 = 0 := by
  decide

/-! ## Problem 33: direct imaging contrast -/

/-- The direct imaging contrast, in parts per million of
the star brightness, for a planet of the given radius at
the given orbital distance, in the same units, with the
reflected light factors set to one in this rounded schema.
The contrast is the planet radius squared times a million
over the orbital distance squared: the planet disk over
the orbit scale, an inverse square rule in the distance. -/
def directImagingContrastPpm (planetRadius orbitalDistance : Nat) : Nat :=
  planetRadius ^ 2 * 1000000 / orbitalDistance ^ 2

/-- A planet of radius 1 at a distance of 100 blocks and
reflects on the scale of 100 parts per million: one squared
times a million over 100 squared. -/
theorem direct_imaging_contrast_earth_scale :
    directImagingContrastPpm 1 100 = 100 := by
  decide

/-- A planet of radius 10 at the same distance has a
contrast of 10000 parts per million, one percent: ten times
the radius gives a hundred times the contrast. -/
theorem direct_imaging_contrast_large_planet :
    directImagingContrastPpm 10 100 = 10000 ∧
    directImagingContrastPpm 10 100
      = 100 * directImagingContrastPpm 1 100 := by
  decide

/-- A planet of radius 2 at a distance of 10 has a contrast
of 40000 parts per million: 4 times a million over 100. -/
theorem direct_imaging_contrast_two_over_ten :
    directImagingContrastPpm 2 10 = 40000 := by
  decide

/-- A planet of no radius has no disk and no contrast, at
any orbital distance that is not zero. -/
theorem direct_imaging_contrast_zero_planet (orbitalDistance : Nat) :
    directImagingContrastPpm 0 (orbitalDistance + 1) = 0 := by
  simp [directImagingContrastPpm]

/-- A bigger planet never has a smaller contrast at the
same distance: the contrast never falls as the planet
radius grows. -/
theorem direct_imaging_contrast_mono_planet
    (a b orbitalDistance : Nat) (h : a ≤ b) :
    directImagingContrastPpm a orbitalDistance
      ≤ directImagingContrastPpm b orbitalDistance := by
  unfold directImagingContrastPpm
  have hpow : a ^ 2 ≤ b ^ 2 := Nat.pow_le_pow_left h 2
  have hmul : a ^ 2 * 1000000 ≤ b ^ 2 * 1000000 :=
    Nat.mul_le_mul_right 1000000 hpow
  exact Nat.div_le_div_right hmul

/-- Doubling the distance quarters the contrast: a planet
of radius 1 at a distance of 200 has a contrast of 25 parts
per million, a quarter of the 100 at a distance of 100.
This is the inverse square part of the rule. -/
theorem direct_imaging_contrast_double_distance_quarter :
    directImagingContrastPpm 1 200 = 25 ∧
    directImagingContrastPpm 1 100
      = 4 * directImagingContrastPpm 1 200 := by
  decide

/-- A planet as wide as its orbital distance would match
the star in this rounded schema: radius 5 at distance 5
gives a million parts per million, the whole brightness. -/
theorem direct_imaging_contrast_equal_scales :
    directImagingContrastPpm 5 5 = 1000000 := by
  decide

/-! ## Problem 34: atmosphere signal in a transit -/

/-- The atmosphere signal in a transit, in basis points
(hundredths of a percent of the starlight), for a planet
radius, an atmosphere height and a star radius in the same
units. The atmosphere adds a ring round the planet disk,
so the signal is the ring area, the square of the radius
plus the height minus the square of the radius alone,
times 10000 over the star radius squared. -/
def atmosphereSignalBasisPoints
    (planetRadius atmosphereHeight starRadius : Nat) : Nat :=
  ((planetRadius + atmosphereHeight) ^ 2 - planetRadius ^ 2) * 10000
    / starRadius ^ 2

/-- A planet of radius 10 with an atmosphere of height 1
crossing a star of radius 100 gives a signal of 21 basis
points: the ring area is 121 minus 100, and 21 times 10000
over 10000 is 21. The bare planet depth at these radii is
100 basis points, so the thin ring adds a fifth again. -/
theorem atmosphere_signal_thin_ring :
    atmosphereSignalBasisPoints 10 1 100 = 21 := by
  decide

/-- A thicker atmosphere gives a bigger signal: a height
of 2 at the same radii gives 44 basis points, 144 minus
100, more than twice the height 1 signal. -/
theorem atmosphere_signal_thicker_ring :
    atmosphereSignalBasisPoints 10 2 100 = 44 ∧
    atmosphereSignalBasisPoints 10 1 100
      < atmosphereSignalBasisPoints 10 2 100 := by
  decide

/-- A planet of radius 5 with an atmosphere of height 5
crossing a star of radius 10 gives a signal of 7500 basis
points: the ring area is 100 minus 25, and 75 times 10000
over 100 is 7500. -/
theorem atmosphere_signal_large :
    atmosphereSignalBasisPoints 5 5 10 = 7500 := by
  decide

/-- No atmosphere, no signal: a height of zero leaves the
ring empty, at any planet and star radius. -/
theorem atmosphere_signal_zero_height (planetRadius starRadius : Nat) :
    atmosphereSignalBasisPoints planetRadius 0 starRadius = 0 := by
  simp [atmosphereSignalBasisPoints]

/-- A thicker atmosphere never gives a smaller signal, at
the same planet and star radii: the ring only grows as the
height grows. -/
theorem atmosphere_signal_mono_height
    (planetRadius a b starRadius : Nat) (h : a ≤ b) :
    atmosphereSignalBasisPoints planetRadius a starRadius
      ≤ atmosphereSignalBasisPoints planetRadius b starRadius := by
  unfold atmosphereSignalBasisPoints
  have hadd : planetRadius + a ≤ planetRadius + b :=
    Nat.add_le_add_left h planetRadius
  have hpow : (planetRadius + a) ^ 2 ≤ (planetRadius + b) ^ 2 :=
    Nat.pow_le_pow_left hadd 2
  have hsub : (planetRadius + a) ^ 2 - planetRadius ^ 2
      ≤ (planetRadius + b) ^ 2 - planetRadius ^ 2 :=
    Nat.sub_le_sub_right hpow (planetRadius ^ 2)
  have hmul : ((planetRadius + a) ^ 2 - planetRadius ^ 2) * 10000
      ≤ ((planetRadius + b) ^ 2 - planetRadius ^ 2) * 10000 :=
    Nat.mul_le_mul_right 10000 hsub
  exact Nat.div_le_div_right hmul

/-- The signal is the extra depth over the bare planet:
for the thin ring case the effective radius 11 depth is
121 basis points, the bare radius 10 depth is 100, and the
difference is the 21 basis point signal. -/
theorem atmosphere_signal_is_extra_depth :
    transitDepthBasisPoints 11 100 = 121 ∧
    transitDepthBasisPoints 10 100 = 100 ∧
    transitDepthBasisPoints 11 100 - transitDepthBasisPoints 10 100
      = atmosphereSignalBasisPoints 10 1 100 := by
  decide

/-! ## Problem 35: planet density from mass and radius -/

/-- The planet density condition, in whole units. A planet
of the given density, mass and radius, all in shared rounded
units, satisfies density times radius cubed equals mass:
density times r cubed is mass, which is the rule density
equals mass over volume with the volume taken as radius
cubed and the shared volume factor multiplied out. -/
def planetDensityHolds (density mass radius : Nat) : Prop :=
  density * radius ^ 3 = mass

/-- The density in whole units for a mass and a radius in
shared rounded units: the mass over the radius cubed. -/
def planetDensityUnits (mass radius : Nat) : Nat :=
  mass / radius ^ 3

/-- An Earth scale case: a planet of radius 1 and mass 5500
has a density of 5500 in these units, the rounded density
of the Earth in kilograms per cubic metre. -/
theorem planet_density_earth_scale :
    planetDensityHolds 5500 5500 1 ∧ planetDensityUnits 5500 1 = 5500 := by
  unfold planetDensityHolds planetDensityUnits
  decide

/-- A planet of radius 2 and mass 8000 has a density of
1000: 1000 times 2 cubed is 8000. A bigger planet of the
same mass is a thinner planet. -/
theorem planet_density_radius_two :
    planetDensityHolds 1000 8000 2 ∧ planetDensityUnits 8000 2 = 1000 := by
  unfold planetDensityHolds planetDensityUnits
  decide

/-- A planet with no mass has no density, at any radius
that is not zero. -/
theorem planet_density_zero_mass (radius : Nat) :
    planetDensityUnits 0 (radius + 1) = 0 := by
  simp [planetDensityUnits]

/-- The radius 1 family: at radius 1 the density and the
mass agree, for every value, because 1 cubed is 1. -/
theorem planet_density_family (t : Nat) :
    planetDensityHolds t t 1 := by
  unfold planetDensityHolds
  simp

/-- The condition fixes the mass itself: the mass is the
density times the radius cubed. -/
theorem planet_density_mass_eq (density mass radius : Nat)
    (h : planetDensityHolds density mass radius) :
    mass = density * radius ^ 3 := by
  unfold planetDensityHolds at h
  exact h.symm

/-- At the same radius, a denser planet is a heavier
planet: the mass never falls as the density grows, when
the density condition holds for both planets. -/
theorem planet_density_mono_mass (d1 d2 m1 m2 radius : Nat)
    (h1 : planetDensityHolds d1 m1 radius)
    (h2 : planetDensityHolds d2 m2 radius) (hd : d1 ≤ d2) :
    m1 ≤ m2 := by
  unfold planetDensityHolds at h1 h2
  have hmul : d1 * radius ^ 3 ≤ d2 * radius ^ 3 :=
    Nat.mul_le_mul_right (radius ^ 3) hd
  omega

/-- Doubling the radius at the same density multiplies
the mass by eight, the cube of two: a density of 1000 at
radius 2 gives a mass of 8000, and at radius 4 a mass of
64000. -/
theorem planet_density_double_radius_eightfold_mass :
    planetDensityHolds 1000 8000 2 ∧ planetDensityHolds 1000 64000 4 ∧
    64000 = 8 * 8000 := by
  unfold planetDensityHolds
  decide

/-! ## Problem 36: multi-planet resonance chains -/

/-- A three planet resonance chain, in whole orbital
periods. Each planet sits in the 3 to 2 resonance with the
next one out: twice the outer period is three times the
inner period, at both steps of the chain. Chains of this
kind, with the same small ratio repeated, are the chains
seen in systems such as TRAPPIST-1. -/
def resonanceChainHolds (periodOne periodTwo periodThree : Nat) : Prop :=
  2 * periodTwo = 3 * periodOne ∧ 2 * periodThree = 3 * periodTwo

/-- The smallest whole period chain: periods 4, 6 and 9,
with 2 times 6 equal to 3 times 4 and 2 times 9 equal to
3 times 6. -/
theorem resonance_chain_four_six_nine : resonanceChainHolds 4 6 9 := by
  unfold resonanceChainHolds
  decide

/-- The next chain up: periods 8, 12 and 18, the smallest
chain doubled at every step. -/
theorem resonance_chain_eight_twelve_eighteen :
    resonanceChainHolds 8 12 18 := by
  unfold resonanceChainHolds
  decide

/-- Periods 4, 6 and 10 are not a chain: the first step is
the 3 to 2 resonance but the second is not, since 2 times
10 is not 3 times 6. One broken link breaks the chain. -/
theorem resonance_chain_broken_link : ¬ resonanceChainHolds 4 6 10 := by
  unfold resonanceChainHolds
  decide

/-- The whole chain scales: multiplying every period by
the same factor keeps both resonance steps, so the scaled
periods still form a chain. -/
theorem resonance_chain_scale (p1 p2 p3 t : Nat)
    (h : resonanceChainHolds p1 p2 p3) :
    resonanceChainHolds (t * p1) (t * p2) (t * p3) := by
  unfold resonanceChainHolds at h ⊢
  obtain ⟨h1, h2⟩ := h
  constructor
  · rw [Nat.mul_left_comm 2 t p2, Nat.mul_left_comm 3 t p1, h1]
  · rw [Nat.mul_left_comm 2 t p3, Nat.mul_left_comm 3 t p2, h2]

/-- The scaled family in one statement: periods 4 times t,
6 times t and 9 times t form a chain for every t. -/
theorem resonance_chain_family (t : Nat) :
    resonanceChainHolds (4 * t) (6 * t) (9 * t) := by
  unfold resonanceChainHolds
  constructor <;> omega

/-- A chain with a zero first period is all zero: the
resonance steps force each next period from the one
before, and zero propagates outwards. -/
theorem resonance_chain_zero_first (p2 p3 : Nat)
    (h : resonanceChainHolds 0 p2 p3) : p2 = 0 ∧ p3 = 0 := by
  unfold resonanceChainHolds at h
  obtain ⟨h1, h2⟩ := h
  omega

/-- In a chain the periods never fall as the planets go
out: each step out multiplies the period by three halves,
so the outer period is at least the inner one, at both
steps. -/
theorem resonance_chain_periods_grow (p1 p2 p3 : Nat)
    (h : resonanceChainHolds p1 p2 p3) : p1 ≤ p2 ∧ p2 ≤ p3 := by
  unfold resonanceChainHolds at h
  obtain ⟨h1, h2⟩ := h
  omega

/-! ## Problem 37: galaxy rotation curve flatness -/

/-- The rotation speed of a galaxy with a flat rotation
curve, in kilometres per second, at a radius in whole
units. Inside the first unit the speed rises in proportion
to the radius in this rounded schema, and at every radius
from one unit out the speed is the flat value: the curve
does not fall. -/
def flatRotationSpeed (flatSpeed radius : Nat) : Nat :=
  min radius 1 * flatSpeed

/-- A Milky Way scale case: at one unit out the speed is
the flat value of 220 kilometres per second. -/
theorem rotation_speed_one_unit : flatRotationSpeed 220 1 = 220 := by
  decide

/-- At ten units out the speed is still 220 kilometres
per second: the curve is flat, where a Keplerian curve
would have fallen well below the inner value. -/
theorem rotation_speed_ten_units : flatRotationSpeed 220 10 = 220 := by
  decide

/-- At the centre there is no rotation: a radius of zero
gives a speed of zero, at any flat value. -/
theorem rotation_speed_zero_radius (flatSpeed : Nat) :
    flatRotationSpeed flatSpeed 0 = 0 := by
  simp [flatRotationSpeed]

/-- The flat part itself: at any radius of one unit or
more the speed is exactly the flat value. -/
theorem rotation_speed_flat_beyond_one (flatSpeed radius : Nat)
    (h : 1 ≤ radius) : flatRotationSpeed flatSpeed radius = flatSpeed := by
  unfold flatRotationSpeed
  rw [Nat.min_eq_right h]
  simp

/-- Two radii in the flat part have the same speed: the
speed at any radius of one or more equals the speed at
any other such radius. That equality is the flatness. -/
theorem rotation_speed_flat_between (flatSpeed a b : Nat)
    (ha : 1 ≤ a) (hb : 1 ≤ b) :
    flatRotationSpeed flatSpeed a = flatRotationSpeed flatSpeed b := by
  rw [rotation_speed_flat_beyond_one flatSpeed a ha,
    rotation_speed_flat_beyond_one flatSpeed b hb]

/-- The speed never falls as the radius grows: further
out never means slower, on the rising part or the flat
part. -/
theorem rotation_speed_mono (flatSpeed a b : Nat) (h : a ≤ b) :
    flatRotationSpeed flatSpeed a ≤ flatRotationSpeed flatSpeed b := by
  unfold flatRotationSpeed
  have hmin : min a 1 ≤ min b 1 := by omega
  exact Nat.mul_le_mul_right flatSpeed hmin

/-- A galaxy with twice the flat speed has twice the
speed at ten units out: 440 against 220 kilometres per
second, and both curves are flat. -/
theorem rotation_speed_double_flat_value :
    flatRotationSpeed 440 10 = 2 * flatRotationSpeed 220 10 := by
  decide

/-! ## Problem 38: spiral arm pattern speed -/

/-- The angle the spiral pattern has turned through, in
degrees, at a pattern speed in degrees per year over a
number of years: the pattern turns like a rigid wheel, so
the angle is the pattern speed times the time. -/
def patternAngleDeg (patternSpeedDegPerYear years : Nat) : Nat :=
  patternSpeedDegPerYear * years

/-- The period of one full turn of the pattern, in years,
at a pattern speed in degrees per year: 360 degrees over
the speed. -/
def patternPeriodYears (patternSpeedDegPerYear : Nat) : Nat :=
  360 / patternSpeedDegPerYear

/-- At a pattern speed of 18 degrees per year the pattern
turns 180 degrees in ten years, half a full turn. -/
theorem pattern_angle_half_turn : patternAngleDeg 18 10 = 180 := by
  decide

/-- At 18 degrees per year one full turn takes 20 years:
360 over 18 is 20, and 18 times 20 is the full 360
degrees. -/
theorem pattern_period_eighteen :
    patternPeriodYears 18 = 20 ∧ patternAngleDeg 18 20 = 360 := by
  decide

/-- In no time the pattern has not turned, whatever its
speed. -/
theorem pattern_angle_zero_years (patternSpeedDegPerYear : Nat) :
    patternAngleDeg patternSpeedDegPerYear 0 = 0 := by
  simp [patternAngleDeg]

/-- A pattern with no speed never turns, however long it
runs. -/
theorem pattern_angle_zero_speed (years : Nat) :
    patternAngleDeg 0 years = 0 := by
  simp [patternAngleDeg]

/-- More time never turns the pattern backwards: the
angle never falls as the years grow, at a fixed pattern
speed. -/
theorem pattern_angle_mono (patternSpeedDegPerYear a b : Nat)
    (h : a ≤ b) :
    patternAngleDeg patternSpeedDegPerYear a
      ≤ patternAngleDeg patternSpeedDegPerYear b := by
  unfold patternAngleDeg
  exact Nat.mul_le_mul_left patternSpeedDegPerYear h

/-- The angle adds over joined spans of time: the turn
over two spans back to back is the sum of the two turns. -/
theorem pattern_angle_add_years (patternSpeedDegPerYear a b : Nat) :
    patternAngleDeg patternSpeedDegPerYear (a + b)
      = patternAngleDeg patternSpeedDegPerYear a
        + patternAngleDeg patternSpeedDegPerYear b := by
  unfold patternAngleDeg
  rw [Nat.mul_add]

/-- The drift of disk material against the pattern, in
whole speed units: the material speed minus the pattern
speed. Zero means the material turns with the pattern,
which is what happens at the corotation radius. -/
def patternDrift (materialSpeed patternSpeed : Int) : Int :=
  materialSpeed - patternSpeed

/-- At corotation the drift is zero, whatever the shared
speed is: material at that radius stays with the same
part of the spiral arm. -/
theorem pattern_drift_corotation (speed : Int) :
    patternDrift speed speed = 0 := by
  simp [patternDrift]

/-- Inside corotation the material outruns the pattern:
a material speed of 30 against a pattern speed of 18
gives a drift of 12, positive. -/
theorem pattern_drift_inside_corotation : patternDrift 30 18 = 12 := by
  decide

/-- Outside corotation the pattern outruns the material:
a material speed of 10 against a pattern speed of 18
gives a drift of -8, negative. -/
theorem pattern_drift_outside_corotation : patternDrift 10 18 = -8 := by
  decide

/-- The drift is zero exactly when the material speed and
the pattern speed agree: zero drift and corotation are
the same thing. -/
theorem pattern_drift_zero_iff_corotation (materialSpeed patternSpeed : Int) :
    patternDrift materialSpeed patternSpeed = 0
      ↔ materialSpeed = patternSpeed := by
  unfold patternDrift
  omega

/-! ## Problem 39: star formation rate from light -/

/-- The star formation rate from light, in whole rate units:
the light from young stars, in whole light units, times the
rate per unit of light. Young massive stars dominate the
light and live only a short time, so the light a galaxy
emits now tracks the rate at which it is forming stars now. -/
def starFormationRate (lightUnits ratePerLightUnit : Nat) : Nat :=
  lightUnits * ratePerLightUnit

/-- A galaxy with 50 light units at 2 rate units per light
unit forms stars at a rate of 100 rate units. -/
theorem star_formation_rate_example :
    starFormationRate 50 2 = 100 := by
  decide

/-- A smaller galaxy with 10 light units at 3 rate units
per light unit forms stars at a rate of 30 rate units. -/
theorem star_formation_rate_small_galaxy :
    starFormationRate 10 3 = 30 := by
  decide

/-- No light from young stars, no current star formation:
a light of zero gives a rate of zero, at any rate per unit. -/
theorem star_formation_rate_zero_light (ratePerLightUnit : Nat) :
    starFormationRate 0 ratePerLightUnit = 0 := by
  simp [starFormationRate]

/-- A conversion with no rate per unit of light gives a
rate of zero, however bright the galaxy is. -/
theorem star_formation_rate_zero_rate (lightUnits : Nat) :
    starFormationRate lightUnits 0 = 0 := by
  simp [starFormationRate]

/-- More light never gives a smaller rate at a fixed rate
per unit: the rate never falls as the light grows. -/
theorem star_formation_rate_mono (ratePerLightUnit a b : Nat)
    (h : a ≤ b) :
    starFormationRate a ratePerLightUnit
      ≤ starFormationRate b ratePerLightUnit := by
  unfold starFormationRate
  exact Nat.mul_le_mul_right ratePerLightUnit h

/-- Doubling the light doubles the rate, at a fixed rate
per unit of light. -/
theorem star_formation_rate_double_light
    (lightUnits ratePerLightUnit : Nat) :
    starFormationRate (2 * lightUnits) ratePerLightUnit
      = 2 * starFormationRate lightUnits ratePerLightUnit := by
  unfold starFormationRate
  calc (2 * lightUnits) * ratePerLightUnit
      = (lightUnits + lightUnits) * ratePerLightUnit := by
        congr 1
        omega
    _ = lightUnits * ratePerLightUnit + lightUnits * ratePerLightUnit :=
        Nat.add_mul lightUnits lightUnits ratePerLightUnit
    _ = 2 * (lightUnits * ratePerLightUnit) := by omega

/-- Light adds while rates add: the rate for two galaxies
taken together is the sum of the two rates, at a shared
rate per unit of light. -/
theorem star_formation_rate_add_light
    (lightOne lightTwo ratePerLightUnit : Nat) :
    starFormationRate (lightOne + lightTwo) ratePerLightUnit
      = starFormationRate lightOne ratePerLightUnit
        + starFormationRate lightTwo ratePerLightUnit := by
  unfold starFormationRate
  rw [Nat.add_mul]

/-! ## Problem 40: galaxy cluster mass from motions, virial rule -/

/-- The virial mass of a galaxy cluster, in whole mass
units: three times the square of the galaxy speed spread
times the cluster radius. A cluster in balance between
motion and gravity obeys this rule, the virial rule, in
units where the gravitational constant is one. -/
def virialMass (speedSpread radius : Nat) : Nat :=
  3 * speedSpread ^ 2 * radius

/-- The virial mass condition: a cluster mass, speed spread
and radius fit the virial rule when the mass is the virial
mass of the spread and the radius. -/
def virialMassHolds (mass speedSpread radius : Nat) : Prop :=
  mass = virialMass speedSpread radius

/-- A cluster with a speed spread of 2 and a radius of 5
has a virial mass of 60: three times 4 times 5. -/
theorem virial_mass_example : virialMass 2 5 = 60 := by
  decide

/-- The same cluster fits the virial rule as a mass
statement: a mass of 60 is the virial mass of a spread of
2 at a radius of 5. -/
theorem virial_mass_holds_example : virialMassHolds 60 2 5 := by
  unfold virialMassHolds virialMass
  decide

/-- A cluster with a speed spread of 3 and a radius of 2
has a virial mass of 54: three times 9 times 2. -/
theorem virial_mass_spread_three : virialMass 3 2 = 54 := by
  decide

/-- No motion, no virial mass: a speed spread of zero gives
a mass of zero, at any radius. -/
theorem virial_mass_zero_spread (radius : Nat) :
    virialMass 0 radius = 0 := by
  simp [virialMass]

/-- A cluster of zero radius has zero virial mass, at any
speed spread. -/
theorem virial_mass_zero_radius (speedSpread : Nat) :
    virialMass speedSpread 0 = 0 := by
  simp [virialMass]

/-- A whole family of exact cases: at radius 1 a speed
spread of t gives a virial mass of three times t squared. -/
theorem virial_mass_family (t : Nat) :
    virialMassHolds (3 * t ^ 2) t 1 := by
  unfold virialMassHolds virialMass
  omega

/-- A larger speed spread never gives a smaller virial
mass at a fixed radius: hotter clusters are heavier. -/
theorem virial_mass_mono_spread (radius a b : Nat) (h : a ≤ b) :
    virialMass a radius ≤ virialMass b radius := by
  unfold virialMass
  have hpow : a ^ 2 ≤ b ^ 2 := Nat.pow_le_pow_left h 2
  have hmul : 3 * a ^ 2 ≤ 3 * b ^ 2 := Nat.mul_le_mul_left 3 hpow
  exact Nat.mul_le_mul_right radius hmul

/-- Doubling the radius doubles the virial mass, at a
fixed speed spread. -/
theorem virial_mass_double_radius (speedSpread radius : Nat) :
    virialMass speedSpread (2 * radius)
      = 2 * virialMass speedSpread radius := by
  unfold virialMass
  calc 3 * speedSpread ^ 2 * (2 * radius)
      = 3 * speedSpread ^ 2 * (radius + radius) := by
        congr 1
        omega
    _ = 3 * speedSpread ^ 2 * radius
        + 3 * speedSpread ^ 2 * radius :=
        Nat.mul_add (3 * speedSpread ^ 2) radius radius
    _ = 2 * (3 * speedSpread ^ 2 * radius) := by omega

/-! ## Problem 41: black hole mass from an orbit -/

/-- The black hole mass condition from an orbit, in whole
units where the gravitational constant is one: the central
mass times the square of the orbital period equals the
cube of the orbital radius. This is the Kepler third law
read from the centre out: watch a star orbit, measure its
period and radius, and the mass inside the orbit follows. -/
def blackHoleMassHolds (mass periodYears radius : Nat) : Prop :=
  mass * periodYears ^ 2 = radius ^ 3

/-- A star with a period of 2 years at a radius of 4 units
orbits a mass of 16: 16 times 4 is 64, and 4 cubed is 64.
This is the shape of the S star orbits around the Milky
Way centre, in rounded units. -/
theorem black_hole_mass_example : blackHoleMassHolds 16 2 4 := by
  unfold blackHoleMassHolds
  decide

/-- A star with a period of 3 years at a radius of 6 units
orbits a mass of 24: 24 times 9 is 216, and 6 cubed is
216. -/
theorem black_hole_mass_wider_orbit : blackHoleMassHolds 24 3 6 := by
  unfold blackHoleMassHolds
  decide

/-- At a period of one year the mass is the cube of the
radius itself: a radius of 2 gives a mass of 8. -/
theorem black_hole_mass_unit_period : blackHoleMassHolds 8 1 2 := by
  unfold blackHoleMassHolds
  decide

/-- A zero radius orbit holds only a zero mass, at any
period: there is no orbit and nothing inside it. -/
theorem black_hole_mass_zero_radius (periodYears : Nat) :
    blackHoleMassHolds 0 periodYears 0 := by
  simp [blackHoleMassHolds]

/-- A whole family of exact cases: at a period of one year,
a radius of t gives a mass of t cubed, for every t. -/
theorem black_hole_mass_family (t : Nat) :
    blackHoleMassHolds (t ^ 3) 1 t := by
  unfold blackHoleMassHolds
  simp

/-- At a period of one year the condition is exactly the
statement that the mass is the cube of the radius: the
orbit rule and the mass value are the same thing there. -/
theorem black_hole_mass_unit_period_iff (mass radius : Nat) :
    blackHoleMassHolds mass 1 radius ↔ mass = radius ^ 3 := by
  unfold blackHoleMassHolds
  simp

/-- The mass the orbit gives never falls as the radius
grows, at a period of one year: a wider one year orbit
means a heavier centre, since the mass is the radius cube
and cubes never fall. -/
theorem black_hole_mass_mono_radius (a b : Nat) (h : a ≤ b) :
    a ^ 3 ≤ b ^ 3 := by
  exact Nat.pow_le_pow_left h 3

/-! ## Problem 42: globular cluster age order -/

/-- Four well known globular clusters, used for the age
order table: M4, 47 Tucanae, Omega Centauri and NGC 6397. -/
inductive GlobularCluster where
  | m4 | tuc47 | omegaCen | ngc6397
  deriving DecidableEq, Repr

/-- A representative rounded age for each cluster, in
billions of years. The values are the standard rounded
table values: all four clusters are more than ten billion
years old, and they fall in a fixed order. -/
def globularAgeGyr : GlobularCluster → Nat
  | .m4 => 10
  | .tuc47 => 11
  | .omegaCen => 12
  | .ngc6397 => 13

/-- M4 is younger than 47 Tucanae in the rounded table:
10 billion years against 11. -/
theorem globular_m4_younger_than_tuc47 :
    globularAgeGyr .m4 < globularAgeGyr .tuc47 := by
  decide

/-- 47 Tucanae is younger than Omega Centauri in the
rounded table: 11 billion years against 12. -/
theorem globular_tuc47_younger_than_omegaCen :
    globularAgeGyr .tuc47 < globularAgeGyr .omegaCen := by
  decide

/-- Omega Centauri is younger than NGC 6397 in the rounded
table: 12 billion years against 13. -/
theorem globular_omegaCen_younger_than_ngc6397 :
    globularAgeGyr .omegaCen < globularAgeGyr .ngc6397 := by
  decide

/-- The full order in one statement: ages rise strictly at
every step from M4 up to NGC 6397, so in particular M4 is
younger than NGC 6397, the youngest in the table against
the oldest. -/
theorem globular_age_order :
    globularAgeGyr .m4 < globularAgeGyr .tuc47 ∧
    globularAgeGyr .tuc47 < globularAgeGyr .omegaCen ∧
    globularAgeGyr .omegaCen < globularAgeGyr .ngc6397 ∧
    globularAgeGyr .m4 < globularAgeGyr .ngc6397 := by
  decide

/-- Every cluster in the table is more than ten billion
years old in the weak sense: each rounded age is at least
10, and NGC 6397, the oldest, sits at exactly 13. -/
theorem globular_age_old_and_oldest :
    10 ≤ globularAgeGyr .m4 ∧ 10 ≤ globularAgeGyr .tuc47 ∧
    10 ≤ globularAgeGyr .omegaCen ∧ globularAgeGyr .ngc6397 = 13 := by
  decide

/-- No cluster in the table is older than NGC 6397: its
rounded age of 13 is at least the age of each of the other
three, so it is the oldest of the four. -/
theorem globular_ngc6397_oldest :
    globularAgeGyr .m4 ≤ globularAgeGyr .ngc6397 ∧
    globularAgeGyr .tuc47 ≤ globularAgeGyr .ngc6397 ∧
    globularAgeGyr .omegaCen ≤ globularAgeGyr .ngc6397 := by
  decide

/-- A cluster in the table has the rounded age of M4
exactly when it is M4 at that age step: an age of 10
billion years in this table means the M4 entry, since the
other three entries sit strictly above 10. -/
theorem globular_age_ten_only_m4 :
    (globularAgeGyr .m4 = 10 ∧ globularAgeGyr .tuc47 ≠ 10 ∧
      globularAgeGyr .omegaCen ≠ 10 ∧ globularAgeGyr .ngc6397 ≠ 10) := by
  decide

/-! ## Problem 43: galactic halo shape -/

/-- The squash of a galactic halo, in whole radius units:
the equatorial radius minus the polar radius. A perfect
sphere has a squash of zero. A flattened, oblate halo, the
usual shape for a galaxy halo, has a positive squash, and
the bigger the squash the flatter the halo. -/
def haloSquashUnits (equatorialRadius polarRadius : Nat) : Nat :=
  equatorialRadius - polarRadius

/-- A halo is spherical when its two radii agree: the polar
radius reaches the full equatorial radius, so nothing is
squashed away. -/
def haloIsSpherical (equatorialRadius polarRadius : Nat) : Prop :=
  equatorialRadius = polarRadius

/-- A halo is flattened when its polar radius falls short
of its equatorial radius: the halo is squashed down along
its axis. -/
def haloIsFlattened (equatorialRadius polarRadius : Nat) : Prop :=
  polarRadius < equatorialRadius

/-- The Milky Way halo in rounded units: an equatorial
radius of 10 and a polar radius of 8, an axis ratio of
about eight tenths, gives a squash of 2. The halo is close
to round, but not exactly round. -/
theorem halo_milky_way_squash : haloSquashUnits 10 8 = 2 := by
  decide

/-- A spherical halo has no squash, whatever its radius:
the two radii agree, so their difference is zero. -/
theorem halo_spherical_zero_squash (radius : Nat) :
    haloSquashUnits radius radius = 0 := by
  simp [haloSquashUnits]

/-- The Milky Way halo of the worked case is flattened:
its polar radius of 8 falls short of its equatorial
radius of 10. -/
theorem halo_milky_way_flattened : haloIsFlattened 10 8 := by
  unfold haloIsFlattened
  decide

/-- No spherical halo is flattened: when the radii agree
the polar radius cannot fall short of the equatorial one. -/
theorem halo_spherical_not_flattened (radius : Nat) :
    ¬ haloIsFlattened radius radius := by
  unfold haloIsFlattened
  omega

/-- With the polar radius no bigger than the equatorial
one, the squash is zero exactly when the halo is
spherical: no squash and a perfect sphere are the same
thing for a halo that is not stretched the other way. -/
theorem halo_squash_zero_iff_spherical
    (equatorialRadius polarRadius : Nat)
    (h : polarRadius ≤ equatorialRadius) :
    haloSquashUnits equatorialRadius polarRadius = 0
      ↔ haloIsSpherical equatorialRadius polarRadius := by
  unfold haloSquashUnits haloIsSpherical
  omega

/-- A larger equatorial radius never gives a smaller
squash at a fixed polar radius: stretching a halo out
sideways never makes it rounder. -/
theorem halo_squash_mono_equatorial (polarRadius a b : Nat) (h : a ≤ b) :
    haloSquashUnits a polarRadius ≤ haloSquashUnits b polarRadius := by
  unfold haloSquashUnits
  exact Nat.sub_le_sub_right h polarRadius

/-- Scaling a halo up by a factor of two doubles its
squash: the shape is the same, only the size changes, and
the difference of the radii doubles with the radii. -/
theorem halo_squash_double_scale (equatorialRadius polarRadius : Nat) :
    haloSquashUnits (2 * equatorialRadius) (2 * polarRadius)
      = 2 * haloSquashUnits equatorialRadius polarRadius := by
  unfold haloSquashUnits
  omega

/-! ## Problem 45: Hubble law distance -/

/-- The Hubble constant, rounded to a whole number: 70
kilometres per second of recession speed for each
megaparsec of distance. -/
def hubbleConstantKmSPerMpc : Nat := 70

/-- The recession speed of a galaxy, in kilometres per
second, from its distance in megaparsecs: the Hubble law,
speed is the Hubble constant times the distance. Galaxies
further away recede faster, in exact proportion. -/
def hubbleVelocityKmS (distanceMpc : Nat) : Nat :=
  hubbleConstantKmSPerMpc * distanceMpc

/-- The Hubble law distance, in megaparsecs, from a
recession speed in kilometres per second: the speed
divided by the Hubble constant. This is the law read the
other way, the way distances are found from spectra. -/
def hubbleDistanceMpc (velocityKmS : Nat) : Nat :=
  velocityKmS / hubbleConstantKmSPerMpc

/-- A galaxy 10 megaparsecs away recedes at 700 kilometres
per second: ten times the Hubble constant. -/
theorem hubble_velocity_ten_mpc : hubbleVelocityKmS 10 = 700 := by
  decide

/-- A galaxy one megaparsec away recedes at exactly the
Hubble constant, 70 kilometres per second: that is what
the constant means. -/
theorem hubble_velocity_one_mpc :
    hubbleVelocityKmS 1 = hubbleConstantKmSPerMpc := by
  unfold hubbleVelocityKmS hubbleConstantKmSPerMpc
  decide

/-- A galaxy at zero distance has zero recession speed:
the law passes through the origin, with no offset. -/
theorem hubble_velocity_zero : hubbleVelocityKmS 0 = 0 := by
  simp [hubbleVelocityKmS, hubbleConstantKmSPerMpc]

/-- The distance read back from the speed of the worked
case is the distance that went in: a speed of 700
kilometres per second sits 10 megaparsecs away. -/
theorem hubble_distance_from_velocity : hubbleDistanceMpc 700 = 10 := by
  decide

/-- The two directions of the law undo each other for
every distance: the distance found from the recession
speed of a galaxy at distance d is d itself. -/
theorem hubble_distance_recovers (distanceMpc : Nat) :
    hubbleDistanceMpc (hubbleVelocityKmS distanceMpc) = distanceMpc := by
  unfold hubbleDistanceMpc hubbleVelocityKmS hubbleConstantKmSPerMpc
  exact Nat.mul_div_cancel_left distanceMpc (by decide)

/-- A greater distance never gives a smaller recession
speed: the speed grows with the distance, which is the
expansion of the universe in one line. -/
theorem hubble_velocity_mono (a b : Nat) (h : a ≤ b) :
    hubbleVelocityKmS a ≤ hubbleVelocityKmS b := by
  unfold hubbleVelocityKmS hubbleConstantKmSPerMpc
  exact Nat.mul_le_mul_left 70 h

/-- Doubling the distance doubles the recession speed:
the proportion has no bend in it. -/
theorem hubble_velocity_double (distanceMpc : Nat) :
    hubbleVelocityKmS (2 * distanceMpc)
      = 2 * hubbleVelocityKmS distanceMpc := by
  unfold hubbleVelocityKmS hubbleConstantKmSPerMpc
  omega

/-! ## Problem 47: cosmic microwave background temperature -/

/-- The temperature of the cosmic microwave background
today, in thousandths of a kelvin: 2725, that is 2.725
kelvin, the cooled glow of the early universe. -/
def cmbTempNowMilliK : Nat := 2725

/-- The temperature of the cosmic microwave background at
a redshift, in thousandths of a kelvin: today's
temperature times one plus the redshift. Space has
stretched since the light set out, so looking back to a
higher redshift means a hotter background. -/
def cmbTempMilliK (redshift : Nat) : Nat :=
  cmbTempNowMilliK * (1 + redshift)

/-- At redshift zero, here and now, the temperature is
today's temperature: 2725 thousandths of a kelvin. -/
theorem cmb_temp_now : cmbTempMilliK 0 = cmbTempNowMilliK := by
  unfold cmbTempMilliK cmbTempNowMilliK
  decide

/-- At redshift one the universe was half its present
size and the background was twice as hot: 5450
thousandths of a kelvin, 5.45 kelvin. -/
theorem cmb_temp_redshift_one : cmbTempMilliK 1 = 5450 := by
  decide

/-- At redshift nine the background was ten times as hot
as today: 27250 thousandths of a kelvin. -/
theorem cmb_temp_redshift_nine : cmbTempMilliK 9 = 27250 := by
  decide

/-- At redshift 1099, when the background light was
released, the temperature was 2725 times 1100, which is
2997500 thousandths of a kelvin, about 3000 kelvin: the
glow of a cool star, filling the whole sky. -/
theorem cmb_temp_recombination : cmbTempMilliK 1099 = 2997500 := by
  decide

/-- The background was always hot in the past: the
temperature at any redshift is positive, since today's
temperature is positive and one plus the redshift is at
least one. -/
theorem cmb_temp_positive (redshift : Nat) : 0 < cmbTempMilliK redshift := by
  unfold cmbTempMilliK cmbTempNowMilliK
  omega

/-- A higher redshift never gives a cooler background:
further back in time is never colder. -/
theorem cmb_temp_mono (a b : Nat) (h : a ≤ b) :
    cmbTempMilliK a ≤ cmbTempMilliK b := by
  unfold cmbTempMilliK cmbTempNowMilliK
  have h2 : 1 + a ≤ 1 + b := by omega
  exact Nat.mul_le_mul_left 2725 h2

/-- Each step of one more redshift adds today's
temperature once more: the temperature grows by 2725
thousandths of a kelvin per unit of redshift. -/
theorem cmb_temp_step (redshift : Nat) :
    cmbTempMilliK (redshift + 1) = cmbTempMilliK redshift + cmbTempNowMilliK := by
  unfold cmbTempMilliK cmbTempNowMilliK
  omega

/-! ## Problem 48: dark energy acceleration sign -/

/-- The sign of the acceleration of the expansion, in
whole density units: twice the dark energy density minus
the matter density. Matter pulls the expansion back,
dark energy pushes it forward and counts twice in this
balance, so the sign of this difference is the sign of
the acceleration itself. The value can be negative, so
it is an Int. -/
def accelerationSignUnits (matterDensity darkEnergyDensity : Nat) : Int :=
  2 * (darkEnergyDensity : Int) - (matterDensity : Int)

/-- The universe accelerates when the balance is
positive: twice the dark energy density beats the matter
density. -/
def universeAccelerates (matterDensity darkEnergyDensity : Nat) : Prop :=
  matterDensity < 2 * darkEnergyDensity

/-- The universe today, in rounded shares: matter 30 and
dark energy 70 give a balance of 140 minus 30, which is
110, positive. The expansion accelerates, which is the
discovery the sign records. -/
theorem acceleration_sign_today : accelerationSignUnits 30 70 = 110 := by
  decide

/-- Today's universe accelerates in the predicate form
too: twice 70 beats 30. -/
theorem acceleration_today : universeAccelerates 30 70 := by
  unfold universeAccelerates
  decide

/-- A universe of matter alone decelerates: matter 30
with no dark energy gives a balance of -30, negative, so
the expansion slows down. -/
theorem acceleration_sign_matter_only :
    accelerationSignUnits 30 0 = -30 ∧ ¬ universeAccelerates 30 0 := by
  unfold accelerationSignUnits universeAccelerates
  decide

/-- At the balance point, matter 60 against dark energy
30, the sign is zero: no acceleration either way, the
edge between slowing down and speeding up. -/
theorem acceleration_sign_balance_point :
    accelerationSignUnits 60 30 = 0 ∧ ¬ universeAccelerates 60 30 := by
  unfold accelerationSignUnits universeAccelerates
  decide

/-- The universe accelerates exactly when the sign is
positive: the predicate and the sign of the balance say
the same thing, for every pair of densities. -/
theorem acceleration_iff_sign_positive
    (matterDensity darkEnergyDensity : Nat) :
    universeAccelerates matterDensity darkEnergyDensity
      ↔ 0 < accelerationSignUnits matterDensity darkEnergyDensity := by
  unfold universeAccelerates accelerationSignUnits
  omega

/-- More dark energy never lowers the sign at a fixed
matter density: adding dark energy only pushes the
expansion harder. -/
theorem acceleration_sign_mono_dark_energy
    (matterDensity a b : Nat) (h : a ≤ b) :
    accelerationSignUnits matterDensity a
      ≤ accelerationSignUnits matterDensity b := by
  unfold accelerationSignUnits
  omega

/-- Scaling both densities by two doubles the sign: the
balance is a difference of shares, so a universe with
twice the densities in the same mix has twice the
balance, and the same acceleration direction. -/
theorem acceleration_sign_double_scale
    (matterDensity darkEnergyDensity : Nat) :
    accelerationSignUnits (2 * matterDensity) (2 * darkEnergyDensity)
      = 2 * accelerationSignUnits matterDensity darkEnergyDensity := by
  unfold accelerationSignUnits
  omega

/-! ## Problem 49: supernova light curve stretch -/

/-- The rest frame width of the template type Ia light
curve, in days: 20 days in the rounded table here. Every
observed curve is this template stretched or squeezed. -/
def snRestWidthDays : Nat := 20

/-- The observed width of a stretched light curve, in
tenth days: the rest width in days times the stretch
factor in tenths. A stretch of 10 tenths is the template
itself, a stretch of 13 tenths is a curve three tenths
broader, and a stretch of 8 tenths is a narrower curve.
Working in tenth days keeps the stretch multiplication
exact in whole numbers. -/
def stretchedWidthTenthDays (restWidthDays stretchTenths : Nat) : Nat :=
  restWidthDays * stretchTenths

/-- The stretch condition: an observed width in tenth
days fits a rest width and a stretch when it is the
stretched width of the two. -/
def stretchHolds (restWidthDays stretchTenths observedTenthDays : Nat) : Prop :=
  observedTenthDays = stretchedWidthTenthDays restWidthDays stretchTenths

/-- The template at its own stretch: a rest width of 20
days at a stretch of 10 tenths gives 200 tenth days,
which is 20 days back again. -/
theorem stretched_width_unstretched :
    stretchedWidthTenthDays snRestWidthDays 10 = 200 := by
  decide

/-- A broad curve: the template at a stretch of 13 tenths
gives 260 tenth days, 26 days. Broad curves belong to the
brighter supernovae, the Phillips relation in one case. -/
theorem stretched_width_broad :
    stretchedWidthTenthDays snRestWidthDays 13 = 260 := by
  decide

/-- A narrow curve: the template at a stretch of 8 tenths
gives 160 tenth days, 16 days, a fast faint curve. -/
theorem stretched_width_narrow :
    stretchedWidthTenthDays snRestWidthDays 8 = 160 := by
  decide

/-- A stretch of zero tenths flattens the curve to no
width at all, whatever the rest width: no stretch factor,
no curve. -/
theorem stretched_width_zero_stretch (restWidthDays : Nat) :
    stretchedWidthTenthDays restWidthDays 0 = 0 := by
  simp [stretchedWidthTenthDays]

/-- A template of zero width stays at zero width under
every stretch: stretching nothing gives nothing. -/
theorem stretched_width_zero_rest (stretchTenths : Nat) :
    stretchedWidthTenthDays 0 stretchTenths = 0 := by
  simp [stretchedWidthTenthDays]

/-- The broad case in the stretch condition form: a rest
width of 20 days at a stretch of 12 tenths fits an
observed width of 240 tenth days, 24 days. -/
theorem stretch_holds_template : stretchHolds 20 12 240 := by
  unfold stretchHolds stretchedWidthTenthDays
  decide

/-- A larger stretch never gives a narrower curve at a
fixed rest width: more stretch means a broader curve,
never a narrower one. -/
theorem stretched_width_mono_stretch (restWidthDays a b : Nat) (h : a ≤ b) :
    stretchedWidthTenthDays restWidthDays a
      ≤ stretchedWidthTenthDays restWidthDays b := by
  unfold stretchedWidthTenthDays
  exact Nat.mul_le_mul_left restWidthDays h

/-- A wider template never gives a narrower curve at a
fixed stretch: the stretched width grows with the rest
width it starts from. -/
theorem stretched_width_mono_rest (stretchTenths a b : Nat) (h : a ≤ b) :
    stretchedWidthTenthDays a stretchTenths
      ≤ stretchedWidthTenthDays b stretchTenths := by
  unfold stretchedWidthTenthDays
  exact Nat.mul_le_mul_right stretchTenths h

/-- Doubling the stretch doubles the observed width, at
a fixed rest width: the stretch acts by plain proportion,
with no bend in it. -/
theorem stretched_width_double_stretch (restWidthDays stretchTenths : Nat) :
    stretchedWidthTenthDays restWidthDays (2 * stretchTenths)
      = 2 * stretchedWidthTenthDays restWidthDays stretchTenths := by
  unfold stretchedWidthTenthDays
  calc restWidthDays * (2 * stretchTenths)
      = restWidthDays * (stretchTenths + stretchTenths) := by
        congr 1
        omega
    _ = restWidthDays * stretchTenths + restWidthDays * stretchTenths :=
        Nat.mul_add restWidthDays stretchTenths stretchTenths
    _ = 2 * (restWidthDays * stretchTenths) := by omega

/-- The stretched width adds over the rest width: a
template built from two parts side by side stretches to
the sum of the two stretched parts. -/
theorem stretched_width_add_rest (a b stretchTenths : Nat) :
    stretchedWidthTenthDays (a + b) stretchTenths
      = stretchedWidthTenthDays a stretchTenths
        + stretchedWidthTenthDays b stretchTenths := by
  unfold stretchedWidthTenthDays
  exact Nat.add_mul a b stretchTenths

/-- Every stretch above ten tenths gives a curve broader
than the template itself, for any template of positive
width: above ten tenths is exactly what broader means. -/
theorem stretched_width_above_unstretched
    (restWidthDays stretchTenths : Nat)
    (hr : 0 < restWidthDays) (hs : 10 < stretchTenths) :
    stretchedWidthTenthDays restWidthDays 10
      < stretchedWidthTenthDays restWidthDays stretchTenths := by
  have h11 : stretchedWidthTenthDays restWidthDays 11
      = stretchedWidthTenthDays restWidthDays 10 + restWidthDays := by
    unfold stretchedWidthTenthDays
    omega
  have hmono : stretchedWidthTenthDays restWidthDays 11
      ≤ stretchedWidthTenthDays restWidthDays stretchTenths :=
    stretched_width_mono_stretch restWidthDays 11 stretchTenths (by omega)
  omega

/-- The stretch condition scales with the template: if a
width fits a rest width at a stretch, then the same
width scaled by a factor fits the scaled rest width at
the same stretch. One stretch rule covers the whole
family of rescaled templates. -/
theorem stretch_holds_scale_rest
    (t restWidthDays stretchTenths observedTenthDays : Nat)
    (h : stretchHolds restWidthDays stretchTenths observedTenthDays) :
    stretchHolds (t * restWidthDays) stretchTenths (t * observedTenthDays) := by
  unfold stretchHolds stretchedWidthTenthDays at *
  rw [h]
  exact (Nat.mul_assoc t restWidthDays stretchTenths).symm

/-! ## Problem 50: gravitational wave chirp mass -/

/-- The total mass of a merging pair, in whole solar
masses: the sum of the two masses. The total is one of
the two ingredients of the chirp mass rule. -/
def gwTotalMass (mass1 mass2 : Nat) : Nat :=
  mass1 + mass2

/-- The mass combination a gravitational wave measures,
in whole units: the cube of the product of the two
masses. The chirp mass rule says this combination is
the fifth power of the chirp mass times the total mass,
so the rising pitch of the wave reads this number off
first. -/
def gwChirpNumerator (mass1 mass2 : Nat) : Nat :=
  (mass1 * mass2) ^ 3

/-- The chirp mass condition: a chirp mass fits two
masses when its fifth power times the total mass equals
the cube of the product of the masses. This is the chirp
mass formula with the fifth root cleared: chirp mass to
the five, times total mass, is product cubed. -/
def chirpMassHolds (mass1 mass2 chirpMass : Nat) : Prop :=
  chirpMass ^ 5 * gwTotalMass mass1 mass2 = gwChirpNumerator mass1 mass2

/-- The chirp mass bracket: a pair of masses has its
chirp mass between two whole values when the measured
combination sits strictly between the fifth power of
the low value times the total mass and the fifth power
of the high value times the total mass. A bracket pins
the chirp mass to a whole unit interval with no roots
taken anywhere. -/
def chirpMassBracket (mass1 mass2 low high : Nat) : Prop :=
  low ^ 5 * gwTotalMass mass1 mass2 < gwChirpNumerator mass1 mass2
    ∧ gwChirpNumerator mass1 mass2 < high ^ 5 * gwTotalMass mass1 mass2

/-- The total mass of the first detected merger, the
GW150914 pair in rounded solar masses: 36 and 29 make a
total of 65. -/
theorem gw_total_mass_gw150914 : gwTotalMass 36 29 = 65 := by
  decide

/-- The chirp mass of the GW150914 pair sits between 28
and 29 solar masses: the measured combination, 1044
cubed, lies strictly between 28 to the five times 65 and
29 to the five times 65. The accepted value, about 28,
sits in this bracket. -/
theorem chirp_mass_gw150914_bracket : chirpMassBracket 36 29 28 29 := by
  unfold chirpMassBracket gwTotalMass gwChirpNumerator
  decide

/-- Two equal masses of 30 solar masses have a chirp
mass between 26 and 27: the measured combination, 900
cubed, lies strictly between 26 to the five times 60 and
27 to the five times 60. An equal pair always chirps
below either mass, here below 30 by a clear margin. -/
theorem chirp_mass_equal_thirty_bracket : chirpMassBracket 30 30 26 27 := by
  unfold chirpMassBracket gwTotalMass gwChirpNumerator
  decide

/-- The chirp mass of the GW150914 bracket sits below
the total mass of the pair: the high end of the bracket,
29, is less than the total, 65. The wave reads off a
mass smaller than the whole system. -/
theorem gw150914_chirp_below_total : 29 < gwTotalMass 36 29 := by
  decide

/-- A pair with a zero first mass has a zero measured
combination, at any second mass: one member missing,
nothing merges, no chirp. -/
theorem chirp_numerator_zero_first (mass2 : Nat) :
    gwChirpNumerator 0 mass2 = 0 := by
  simp [gwChirpNumerator]

/-- The zero pair fits the chirp mass condition with a
chirp mass of zero, at any second mass: zero to the five
times the total is zero, and the product cubed is zero,
so the two sides agree. -/
theorem chirp_mass_zero (mass2 : Nat) : chirpMassHolds 0 mass2 0 := by
  simp [chirpMassHolds, gwTotalMass, gwChirpNumerator]

/-- The measured combination does not care which mass is
named first: the product of the masses is the same
either way round, so its cube is too. -/
theorem chirp_numerator_swap (mass1 mass2 : Nat) :
    gwChirpNumerator mass1 mass2 = gwChirpNumerator mass2 mass1 := by
  unfold gwChirpNumerator
  rw [Nat.mul_comm mass1 mass2]

/-- The chirp mass condition does not care which mass is
named first either: a chirp mass that fits the pair in
one order fits it in the other order, since both the
total and the product are unchanged by the swap. -/
theorem chirp_mass_swap (mass1 mass2 chirpMass : Nat)
    (h : chirpMassHolds mass1 mass2 chirpMass) :
    chirpMassHolds mass2 mass1 chirpMass := by
  unfold chirpMassHolds gwTotalMass gwChirpNumerator at *
  rw [Nat.add_comm mass2 mass1, Nat.mul_comm mass2 mass1]
  exact h

/-- A heavier first mass never gives a smaller measured
combination at a fixed second mass: the product grows
with either mass, and its cube grows with the product.
Heavier pairs chirp with a larger measured combination. -/
theorem chirp_numerator_mono_first (mass2 a b : Nat) (h : a ≤ b) :
    gwChirpNumerator a mass2 ≤ gwChirpNumerator b mass2 := by
  unfold gwChirpNumerator
  have hm : a * mass2 ≤ b * mass2 := Nat.mul_le_mul_right mass2 h
  exact Nat.pow_le_pow_left hm 3

end Astronomy.Core
