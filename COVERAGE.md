# Coverage, Astronomy, to Mathlib Standard
Date: 2 Dec 2026.
Repo proposed: richardsondx/lean-astronomy.
Rule: a claim needs a definition before Lean can check it.
Rule: phases run in order: floor, core, then advanced.

## Boundary owner decisions for this field
- Owns: coordinates, photometry, orbits as applied data, stars, galaxies, exoplanets. Watches: cosmology theory in Physics in Lean.
- Physics in Lean owns relativity, cosmology theory, and radiation laws. Earth science owns planetary geology. Biology owns life detection claims.
- PROGRAM.md holds the full map. This file follows that map.

## What exists today, honest note
- Mathlib holds geometry, Fourier tools, and analysis that this field needs. Physics in Lean holds relativity, cosmology, and electromagnetism starters, per its audit. No checked broad astronomy library was verified in this run. Catalog data tools exist outside Lean, and they are not proof libraries.
- Items marked unverified need a live check before any claim.
- This run did no web check and no Lean build.

## Floor: definitions that must exist first
- Celestial coordinate types and conversions.
- Magnitude, flux, and luminosity definitions.
- Kepler orbit elements and conversion rules.
- Parallax and distance ladder definitions.
- Blackbody spectrum and stellar class rules.
- Redshift definition and distance links.
- Telescope resolution and signal rules.
- Time scale definitions and conversions.

## Coverage tree, in dependency order
- Part 1: Celestial coordinates and time systems.
- Part 2: Telescopes, detectors, and photometry.
- Part 3: Orbital mechanics and ephemerides.
- Part 4: The Sun: structure and activity.
- Part 5: Stars: classification and spectra.
- Part 6: Stellar structure and evolution.
- Part 7: Exoplanets: detection and properties.
- Part 8: The Milky Way and galactic structure.
- Part 9: Galaxies: types, rotation, and clusters.
- Part 10: Cosmology interfaces, owned with physics.
- Part 11: Black hole observation interfaces.
- Part 12: Variable stars and transients.
- Part 13: Solar system bodies and small bodies.
- Part 14: Astrobiology interfaces, owned with biology.

## Phases
- Floor phase: the floor list above, plus units and basic lemmas.
- Floor phase ends when sample claims state and check in Lean.
- Core phase: parts 1 to 8 of the tree, with textbook level theorems.
- Core phase ends when each part holds definitions and main results.
- Advanced phase: parts 9 to 14, plus research level results.
- Advanced phase ends at no fixed date. Health bounds govern it.
- Each phase needs CI green, sorry 0, and the axiom check green.

## Dependency note
- This library depends on: Physics in Lean relativity, mechanics, and electromagnetism, Mathlib geometry.
- A floor file may not import a later phase file.
- A shared topic imports from its owning repo only, after that repo exists.
