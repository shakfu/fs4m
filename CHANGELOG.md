# Changelog

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/). This project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html). Release tags are bare versions, e.g. `0.1.0`.

This file covers the package as a whole. Per-external changes are in [`fs~`](source/projects/fs_tilde/CHANGELOG.md), [`fs4m~`](source/projects/fs4m_tilde/CHANGELOG.md) and [`fsm~`](source/projects/fsm_tilde/CHANGELOG.md).

## [Unreleased]

## [0.1.0]

- Added Windows x64 support. The externals link the static C runtime (`/MT`), as the Max SDK requires, so fluidsynth is built with it too.

- Added a GitHub Actions workflow that builds static externals on macOS (universal arm64/x86_64) and Windows. Pushing a semver tag publishes `fs4m-<version>.zip`, a Max package holding both platforms' externals. Tags with a pre-release suffix (`0.1.0-rc1`) publish a pre-release.

- Changed linking to fluidsynth's exported CMake package (`FluidSynth::libfluidsynth`) over a hand-written library list. The package carries static dependencies and the Windows library name (`libfluidsynth-3.lib`).

- Changed the macOS deployment target to 12.0. Xcode 27 rejects lower targets, which broke the build.

- Fixed the static fluidsynth build, which was unoptimized: the script set no `CMAKE_BUILD_TYPE`.

- Updated to fluidsynth 2.6.4, from 2.4.4. Since 2.6 fluidsynth uses C++11 threads over glib, so static builds no longer link glib, intl or iconv. The 2.6 build also needs the `gcem` submodule.

## [0.0.3]

## [0.0.2]

## [0.0.1]
