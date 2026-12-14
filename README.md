# Fluidsynth externals for Max/MSP

This project includes a number of in-development Max/MSP externals which work with [Fluidsynth](https://www.fluidsynth.org) `2.6.x`. Releases contain universal macOS (arm64, x86_64) and Windows x64 externals.

## Project History

The development journey began with an attempt to update the original `fluidmax~` code by Norbert Schnell at IRCAM that was included in source distributions of fluidsynth-1.1.7. Further research led to the discovery of Volker Böhm's `fluidsynth~` external based on modified fluidsynth 1.0.8 code. After studying Volker's implementation[^1] included in his [max-thirdParty_externals collection](https://github.com/v7b1/max-thirdParty_externals), the project was restarted with a clear focus on developing externals which support fluidsynth 2.4.x.

[^1]: Volker Böhm's [fluidsynth~](https://github.com/v7b1/max-thirdParty_externals/tree/main/source/projects/fluidsynth_tilde) has a unique special power: self-contained compilation without external dependencies! It is included, for reference, in the `source/thirdparty/fluidsynth_tilde` folder, and can be built via `make thirdparty`.

## Included Externals

The project contains three externals:

1. `fs_tilde` -- the update

   - Updated version of the original Norbert Schnell `fluidmax~` external for Max 8/9.

   - Removed and replaced deprecated functions

   - Made compatible with fluidsynth 2.6.x

2. `fs4m_tilde` -- the rewrite

   - New implementation from scratch

   - Based on fluidsynth 2.6.x

   - Aiming for maximal feature coverage

3. `fsm_tilde` -- the minimal rewrite

   - New minimal implementation from scratch

   - Based on fluidsynth 2.6.x

   - Hooks into fluidsynth's builtin command handling infrastructure

   - Aiming to keep as small as possible (even as single-header lib...)

## Building and Development

- Primary development platform: MacOS M1 Macbook

- Build requirements:

  - Xcode (macOS 12.0 minimum deployment target)

  - fluidsynth >= 2.6 (via Homebrew), or built from source by `make static`

To build with shared libraries:

```sh
brew install fluidsynth
```

then just

```sh
make
```

alternatively, to build with static libraries (this will download and build fluidsynth):

```sh
make static
```

The Homebrew dylib targets the current macOS, so shared builds only run on that version or newer. `make static` produces externals with no non-system dependencies.

### Releases

`.github/workflows/build.yml` builds static externals on macOS and Windows for every push and pull request. Pushing a semver tag (`0.1.0`) publishes `fs4m-<version>.zip`: a Max package with both platforms' externals, the help files and `examples/`. The release notes are that version's section of `CHANGELOG.md`; the release fails if the section is missing or empty. A pre-release tag (`0.1.0-rc1`) publishes a pre-release with the `0.1.0` notes.

The macOS externals are ad-hoc signed, not notarized. After downloading, clear the quarantine flag before loading them in Max:

```sh
xattr -dr com.apple.quarantine fs4m
```

### Windows

Requires Visual Studio 2022 (x64), CMake, and git. The `Makefile` is macOS-only; call CMake directly.

With [vcpkg](https://vcpkg.io). The Max SDK compiles externals with the static CRT (`/MT`), so fluidsynth must use it too:

```sh
vcpkg install fluidsynth:x64-windows-static
cmake -B build -A x64 -DCMAKE_TOOLCHAIN_FILE=%VCPKG_ROOT%/scripts/buildsystems/vcpkg.cmake -DVCPKG_TARGET_TRIPLET=x64-windows-static
cmake --build build --config Release
```

Or build fluidsynth from source, from Git Bash:

```sh
./source/scripts/install_fluidsynth.sh
cmake -B build -A x64 -DBUILD_STATIC=ON
cmake --build build --config Release
```

Both write `.mxe64` files to `externals/`. The `source/tests` programs are skipped on Windows.
