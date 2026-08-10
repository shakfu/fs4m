# Changelog

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/) and [Commons Changelog](https://common-changelog.org). This project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## Types of Changes

- Added: for new features.
- Changed: for changes in existing functionality.
- Deprecated: for soon-to-be removed features.
- Removed: for now removed features.
- Fixed: for any bug fixes.
- Security: in case of vulnerabilities.

---

## [Unreleased]

## [0.1.0] - 2026-08-10

- Added a synth rebuild when max reports a different sample-rate at dsp start.
  Since fluidsynth 2.4.4 `synth.sample-rate` is no longer a realtime setting,
  so setting it in the dsp method had no effect and the synth stayed at the
  rate captured when the object was created. Loaded soundfonts are restored in
  their original order and the reverb and chorus state is preserved; program
  changes are not.

- Fixed allocation of the render buffers, which called `sysmem_resizeptrclear`
  on a null pointer the first time dsp was turned on.

- Fixed object teardown, which removed the object from the dsp chain only after
  freeing the synth and the buffers its perform routine reads.

- Fixed the perform routine to output silence when a render fails, rather than
  copying out whatever the render buffers last held.

- Removed a soundfont load issued from the object constructor before the synth
  existed, duplicating the load that follows synth creation.

- Updated to fluidsynth 2.5.7.

## [0.0.1]

- Updated audio processing methods to work with fluidsynth 2.4.4

- Fixed remaining tuning methods.

- Added more consistent error/post mechanism.

- Added bundler for standalone externals.

- Resolved all remaining warnings.

- Refactored long functions.

- Converted old `fluidmax~` external to moderns idioms.

- Created project.
