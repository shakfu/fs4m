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

- Fixed command output capture on Windows. The temp file lived in `/tmp` and
  needed `unistd.h`; it now lives in Max's temp folder. A failed open is
  reported instead of passing an invalid handle to `fluid_command`, which
  aborts under the MSVC runtime.

- Fixed a buffer over-read: command output filling the whole read buffer left
  no terminating NUL for `post()`.

- Updated to fluidsynth 2.6.4.

## [0.1.0]

- Changed the `bang` note demo to be driven by a clock instead of a loop of `sleep` calls, which blocked the max main thread for the twelve seconds it took to play. Reseeding the random number generator on every bang, which replayed the same sequence each time, was moved to class initialization.

- Added a synth rebuild when max reports a different sample-rate at dsp start. Since fluidsynth 2.4.4 `synth.sample-rate` is no longer a realtime setting, so setting it in the dsp method had no effect and the synth stayed at the rate captured when the object was created. The loaded soundfont is restored; program changes and midi playback are not.

- Fixed a freeze of max together with an audio overload when dsp was turned on. A failing `fluid_synth_write_float` posted an error from the perform routine, once per signal vector, which stalled the dsp chain and flooded the max window. The perform routine now outputs silence instead of posting.

- Fixed allocation of the render buffers, which called `sysmem_resizeptrclear` on a null pointer the first time dsp was turned on.

- Fixed object teardown, which removed the object from the dsp chain only after freeing the synth and the buffers its perform routine reads.

- Updated to fluidsynth 2.5.7.

## [0.0.1]

- Added generic command handling

- Updated audio processing methods to work with fluidsynth 2.4.4

- Added MIDI player, router and command handler

- Created project.
