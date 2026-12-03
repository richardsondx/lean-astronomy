# Coverage map data: Astronomy

Date: 2 Dec 2026.
Repo: richardsondx/lean-astronomy.
Bench: 50 problems, 7 subfields, each problem in exactly one subfield and exactly one set.
Counts: Science in Lean covers 47. Other Lean work covers 3. Neither covers (the gap) 0. Total 50.

## Coordinates and time (7)

| # | Problem | Status | Source or rule |
|---|---|---|---|
| 1 | Equatorial to horizon conversion | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-02, sinAltitudeNano, sinAltitude_equator_meridian_zenith, sinAltitude_pole_star, sinAltitude_equator_horizon, sinAltitude_zenith_when_dec_eq_lat |
| 2 | Sidereal and solar day | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-02, solarDaySeconds, siderealDaySeconds, siderealDays, sidereal_day_shorter, sidereal_day_difference, sidereal_days_one_year, sidereal_days_no_orbit, sidereal_days_excess |
| 3 | Precession cycle period | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-02, fullCircleArcsec, precessionRateArcsecPerYear, precessionPeriodYears, precessionArcsec, precession_one_degree, precession_period_close, precession_mono, precession_two_periods |
| 4 | Parallax distance from angle | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-02, parallaxDistanceMilli, parallax_one_arcsec, parallax_half_arcsec, parallax_quarter_arcsec |
| 5 | Proper motion shift | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-02-wave2, properMotionShiftMilliArcsec, proper_motion_barnards_ten_years, proper_motion_zero_years, proper_motion_zero_rate, proper_motion_mono, proper_motion_double_time |
| 6 | Light travel time correction | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-02-wave2, lightSecondsPerAU, lightTravelSeconds, correctedEventSeconds, light_travel_one_au, light_travel_five_au, light_travel_zero, corrected_event_five_au, light_travel_mono |
| 7 | Meridian transit timing | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-02-wave2, transitTimeSeconds, hourAngleDeg, transit_zero, transit_next, transit_one_day_after, hour_angle_at_transit, hour_angle_six_hours, hour_angle_full_circle |

## Photometry and telescopes (7)

| # | Problem | Status | Source or rule |
|---|---|---|---|
| 8 | Magnitude flux ratio, Pogson rule | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-02-wave2, pogsonRatio, pogson_ratio_zero, pogson_ratio_five_mag, pogson_ratio_ten_mag, pogson_ratio_fifteen_mag, pogson_ratio_add, pogson_ratio_mono |
| 9 | Spectral class temperature order | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-02-wave3, SpectralClass, spectralTempK, spectral_O_hotter_than_B, spectral_B_hotter_than_A, spectral_A_hotter_than_F, spectral_F_hotter_than_G, spectral_G_hotter_than_K, spectral_K_hotter_than_M, spectral_temp_order |
| 10 | Telescope resolution limit, Rayleigh rule | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-02-wave3, rayleighNanoRad, rayleigh_green_100mm, rayleigh_green_200mm, rayleigh_zero_wavelength, rayleigh_mono_wavelength, rayleigh_double_aperture_half |
| 11 | Signal to noise from exposure time | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-02-wave3, signalCounts, snrSquared, snr_hundred_seconds, snr_zero_time, snr_zero_rate, snr_double_time, snr_mono |
| 12 | Extinction dimming | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-02-wave3, extinctedMagnitudeTenths, extinction_zero_airmass, extinction_three_airmasses, extinction_one_airmass, extinction_zero_rate, extinction_mono, extinction_add_airmass |
| 13 | Colour index and temperature | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-02-wave4, colourIndexHundredths, colour_index_sun, colour_index_rigel, colour_index_betelgeuse, colour_index_zero_when_equal, colour_index_swap, colour_index_mono_blue, colour_index_temperature_order |
| 14 | Detector saturation count | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-02-wave4, fullWellElectrons, detectorCounts, detector_counts_below_saturation, detector_counts_saturated, detector_counts_zero_time, detector_counts_le_full_well, detector_counts_eq_full_well, detector_counts_mono |

## Orbits and the solar system (8)

| # | Problem | Status | Source or rule |
|---|---|---|---|
| 15 | Kepler third law, period and distance | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-02-wave4, keplerPeriodSquared, keplerDistanceCubed, keplerThirdHolds, kepler_third_earth, kepler_third_four_au, kepler_third_nine_au, kepler_third_scale_family, kepler_distance_cubed_mono, kepler_third_zero |
| 16 | Kepler second law, equal areas | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-02-wave4, sweptAreaUnits, swept_area_ten_days, swept_area_zero_interval, swept_area_equal_intervals, swept_area_equal_concrete, swept_area_double_length, swept_area_add_intervals, swept_area_mono |
| 17 | Escape speed from a planet | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-02-wave5, escapeSpeedHolds, escape_speed_planet_example, escape_speed_smaller_radius, escape_speed_zero_gravity, escape_speed_family, escape_speed_energy_balance, escape_speed_positive, escape_speed_mono_gravParam |
| 18 | Tidal locking time sign | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-02-wave5, tidalDriftMilli, tidal_drift_earth_moon, tidal_drift_synchronous, tidal_drift_slow_spinner, tidal_drift_swap, tidal_drift_zero_iff_synchronous, tidal_drift_mono_spin |
| 19 | Central configurations in celestial mechanics | Other Lean work covers | Lean 4 formalisation of central configurations in celestial mechanics, Moulton solutions and Saari derivative, flouzzy/smale-problems record, checked 2 Dec 2026 |
| 20 | Moulton collinear solutions | Other Lean work covers | Lean 4 formalisation of central configurations in celestial mechanics, Moulton solutions and Saari derivative, flouzzy/smale-problems record, checked 2 Dec 2026 |
| 21 | Asteroid belt resonance gaps | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-02-wave5, resonanceHolds, resonance_gap_three_to_one, resonance_gap_five_to_two, resonance_gap_seven_to_three, resonance_gap_two_to_one, resonance_kirkwood_gaps, resonance_not_four_against_three, resonance_scale_jupiter, resonance_swap |
| 22 | Comet orbit return period | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-02-wave5, halleyPeriodYears, cometReturnYear, comet_return_zero, comet_return_next, comet_halley_1910_to_1986, comet_halley_second_return, comet_return_mono, comet_return_double |

## Stars and the Sun (7)

| # | Problem | Status | Source or rule |
|---|---|---|---|
| 23 | Stellar class and temperature | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-02-wave6, stellarClassLowerK, stellarClassUpperK, tempInStellarClass, stellar_sun_is_G, stellar_hot_star_is_O, stellar_cool_star_is_M, stellar_sun_not_K, stellar_class_intervals_tile, stellar_class_lower_order, stellar_class_intervals_nonempty |
| 24 | Hydrostatic balance in a star | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-02-wave6, hydrostaticBalanceHolds, hydrostatic_example, hydrostatic_smaller_radius, hydrostatic_double_density, hydrostatic_zero_density, hydrostatic_zero_gravity, hydrostatic_family, hydrostatic_weight_balance |
| 25 | Proton-proton chain order | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-02-wave6, PPStep, ppStepIndex, ppRuns, ppProtonsInPerRun, ppProtonsOutPerRun, ppPositronsOutPerRun, ppHelium4OutPerRun, ppTotal, pp_chain_order, pp_protons_consumed, pp_protons_returned, pp_net_protons, pp_helium4_made, pp_positrons_made, pp_chain_net_reaction |
| 26 | Star lifetime from mass | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-02-wave6, solarLifetimeYears, starLifetimeHolds, star_lifetime_sun, star_lifetime_two_solar, star_lifetime_five_solar, star_lifetime_ten_solar, star_lifetime_double_mass_quarters, star_lifetime_heavier_shorter, star_lifetime_positive, star_lifetime_mass_positive |
| 27 | White dwarf mass limit, Chandrasekhar | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-02-wave7, chandrasekharLimitHundredths, whiteDwarfBelowLimit, chandrasekhar_limit_value, white_dwarf_sun_mass_below, white_dwarf_at_limit, white_dwarf_two_solar_not_below, white_dwarf_just_over_not_below, white_dwarf_below_limit_bound, white_dwarf_below_mono, white_dwarf_over_mono |
| 28 | Supernova types from spectra | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-02-wave7, SupernovaType, classifySupernova, supernova_hydrogen_is_II, supernova_silicon_is_Ia, supernova_helium_is_Ib, supernova_plain_is_Ic, supernova_hydrogen_beats_silicon, supernova_classification_total, supernova_Ia_no_hydrogen |
| 29 | Sunspot cycle period | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-02-wave7, sunspotPeriodYears, sunspotMaximumYear, sunspot_period_value, sunspot_maximum_zero, sunspot_maximum_next, sunspot_maxima_2000, sunspot_maximum_spacing, sunspot_maximum_mono, sunspot_ten_cycles |

## Exoplanets (7)

| # | Problem | Status | Source or rule |
|---|---|---|---|
| 30 | Transit depth from radii | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-02-wave7, transitDepthBasisPoints, transit_depth_earth_sun, transit_depth_jupiter_sun, transit_depth_two_over_ten, transit_depth_zero_planet, transit_depth_mono_planet, transit_depth_jupiter_hundred_earth, transit_depth_equal_radii |
| 31 | Radial velocity wobble amplitude | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-02-wave8, radialVelocityAmplitude, radial_velocity_jupiter_sun, radial_velocity_two_jupiters, radial_velocity_momentum_balance, radial_velocity_zero_planet, radial_velocity_zero_speed, radial_velocity_mono_planet, radial_velocity_lighter_star |
| 32 | Habitable zone distance range | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-02-wave8, habitableZoneInnerHundredths, habitableZoneOuterHundredths, inHabitableZone, habitable_zone_sun_edges, habitable_zone_earth_in_zone, habitable_zone_venus_too_close, habitable_zone_mars_too_far, habitable_zone_brighter_star, habitable_zone_inner_le_outer, habitable_zone_mono, habitable_zone_zero_luminosity |
| 33 | Direct imaging contrast | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-02-wave8, directImagingContrastPpm, direct_imaging_contrast_earth_scale, direct_imaging_contrast_large_planet, direct_imaging_contrast_two_over_ten, direct_imaging_contrast_zero_planet, direct_imaging_contrast_mono_planet, direct_imaging_contrast_double_distance_quarter, direct_imaging_contrast_equal_scales |
| 34 | Atmosphere signal in a transit | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-02-wave8, atmosphereSignalBasisPoints, atmosphere_signal_thin_ring, atmosphere_signal_thicker_ring, atmosphere_signal_large, atmosphere_signal_zero_height, atmosphere_signal_mono_height, atmosphere_signal_is_extra_depth |
| 35 | Planet density from mass and radius | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-02-wave9, planetDensityHolds, planetDensityUnits, planet_density_earth_scale, planet_density_radius_two, planet_density_zero_mass, planet_density_family, planet_density_mass_eq, planet_density_mono_mass, planet_density_double_radius_eightfold_mass |
| 36 | Multi-planet resonance chains | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-02-wave9, resonanceChainHolds, resonance_chain_four_six_nine, resonance_chain_eight_twelve_eighteen, resonance_chain_broken_link, resonance_chain_scale, resonance_chain_family, resonance_chain_zero_first, resonance_chain_periods_grow |

## The Milky Way and galaxies (7)

| # | Problem | Status | Source or rule |
|---|---|---|---|
| 37 | Galaxy rotation curve flatness | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-02-wave9, flatRotationSpeed, rotation_speed_one_unit, rotation_speed_ten_units, rotation_speed_zero_radius, rotation_speed_flat_beyond_one, rotation_speed_flat_between, rotation_speed_mono, rotation_speed_double_flat_value |
| 38 | Spiral arm pattern speed | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-02-wave9, patternAngleDeg, patternPeriodYears, pattern_angle_half_turn, pattern_period_eighteen, pattern_angle_zero_years, pattern_angle_zero_speed, pattern_angle_mono, pattern_angle_add_years, patternDrift, pattern_drift_corotation, pattern_drift_inside_corotation, pattern_drift_outside_corotation, pattern_drift_zero_iff_corotation |
| 39 | Star formation rate from light | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-03, starFormationRate, star_formation_rate_example, star_formation_rate_small_galaxy, star_formation_rate_zero_light, star_formation_rate_zero_rate, star_formation_rate_mono, star_formation_rate_double_light, star_formation_rate_add_light |
| 40 | Galaxy cluster mass from motions, virial rule | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-03, virialMass, virialMassHolds, virial_mass_example, virial_mass_holds_example, virial_mass_spread_three, virial_mass_zero_spread, virial_mass_zero_radius, virial_mass_family, virial_mass_mono_spread, virial_mass_double_radius |
| 41 | Black hole mass from an orbit | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-03, blackHoleMassHolds, black_hole_mass_example, black_hole_mass_wider_orbit, black_hole_mass_unit_period, black_hole_mass_zero_radius, black_hole_mass_family, black_hole_mass_unit_period_iff, black_hole_mass_mono_radius |
| 42 | Globular cluster age order | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-03, GlobularCluster, globularAgeGyr, globular_m4_younger_than_tuc47, globular_tuc47_younger_than_omegaCen, globular_omegaCen_younger_than_ngc6397, globular_age_order, globular_age_old_and_oldest, globular_ngc6397_oldest, globular_age_ten_only_m4 |
| 43 | Galactic halo shape | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-03-wave3, haloSquashUnits, haloIsSpherical, haloIsFlattened, halo_milky_way_squash, halo_spherical_zero_squash, halo_milky_way_flattened, halo_spherical_not_flattened, halo_squash_zero_iff_spherical, halo_squash_mono_equatorial, halo_squash_double_scale |

## Cosmology and transients (7)

| # | Problem | Status | Source or rule |
|---|---|---|---|
| 44 | Redshift, the zero case | Science in Lean covers | richardsondx/lean-astronomy, Floor.lean landed file, Redshift.isZero, zero redshift proved true |
| 45 | Hubble law distance | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-03-wave3, hubbleConstantKmSPerMpc, hubbleVelocityKmS, hubbleDistanceMpc, hubble_velocity_ten_mpc, hubble_velocity_one_mpc, hubble_velocity_zero, hubble_distance_from_velocity, hubble_distance_recovers, hubble_velocity_mono, hubble_velocity_double |
| 46 | FLRW expansion model | Other Lean work covers | Physlib, Cosmology.FLRW Basic and Age modules, module list checked at physlib.io on 2 Dec 2026 |
| 47 | Cosmic microwave background temperature | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-03-wave3, cmbTempNowMilliK, cmbTempMilliK, cmb_temp_now, cmb_temp_redshift_one, cmb_temp_redshift_nine, cmb_temp_recombination, cmb_temp_positive, cmb_temp_mono, cmb_temp_step |
| 48 | Dark energy acceleration sign | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-03-wave3, accelerationSignUnits, universeAccelerates, acceleration_sign_today, acceleration_today, acceleration_sign_matter_only, acceleration_sign_balance_point, acceleration_iff_sign_positive, acceleration_sign_mono_dark_energy, acceleration_sign_double_scale |
| 49 | Supernova light curve stretch | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-03-wave5, snRestWidthDays, stretchedWidthTenthDays, stretchHolds, stretched_width_unstretched, stretched_width_broad, stretched_width_narrow, stretched_width_zero_stretch, stretched_width_zero_rest, stretch_holds_template, stretched_width_mono_stretch, stretched_width_mono_rest, stretched_width_double_stretch, stretched_width_add_rest, stretched_width_above_unstretched, stretch_holds_scale_rest |
| 50 | Gravitational wave chirp mass | Science in Lean covers | richardsondx/lean-astronomy, Core.lean file on branch steward/coverage-2026-12-03-wave5, gwTotalMass, gwChirpNumerator, chirpMassHolds, chirpMassBracket, gw_total_mass_gw150914, chirp_mass_gw150914_bracket, chirp_mass_equal_thirty_bracket, gw150914_chirp_below_total, chirp_numerator_zero_first, chirp_mass_zero, chirp_numerator_swap, chirp_mass_swap, chirp_numerator_mono_first |

## Counting rule

Rule: ours means a landed Science in Lean library states the bench task or a recorded schema form of that bench task's class. Other Lean means a named Lean project outside Science in Lean holds a library start for that bench domain. Neither means the rest. Each problem sits in exactly one set. Source: the bench is defined by Science in Lean for this field, from COVERAGE-ASTRONOMY.md and standard textbook structure, 2 Dec 2026. There is no OpenRSI bench for this field, and no external bench is implied.
