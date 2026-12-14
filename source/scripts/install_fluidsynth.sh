#!/usr/bin/env bash
# pwd -W: git bash on windows gives C:/... paths that native cmake accepts
CWD=$(pwd -W 2>/dev/null || pwd)
THIRDPARTY=${CWD}/build/thirdparty
PREFIX=${THIRDPARTY}/install
REPO=https://github.com/FluidSynth/fluidsynth.git
VERSION=v2.6.4
# e.g. "arm64;x86_64" for a universal build; empty means the host arch
ARCHS=${CMAKE_OSX_ARCHITECTURES:-}

function setup() {
	mkdir -p ${PREFIX}/include && \
	mkdir -p ${PREFIX}/lib
}


function install_fluidsynth() {
	SRC=${THIRDPARTY}/fluidsynth
	# platform-neutral marker: the static lib is libfluidsynth-3.lib on windows
	if [ ! -f ${PREFIX}/lib/cmake/fluidsynth/FluidSynthConfig.cmake ]; then
		rm -rf ${THIRDPARTY}/fluidsynth && \
		mkdir -p ${THIRDPARTY} && \
		git clone --depth=1 -b ${VERSION} ${REPO} ${THIRDPARTY}/fluidsynth && \
		cd ${SRC} && \
		git submodule update --init --depth=1 gcem && \
		mkdir build && cd build && \
		cmake .. \
			-DBUILD_SHARED_LIBS=OFF \
			-Denable-framework=OFF \
			-Denable-alsa=OFF \
			-Denable-aufile=OFF \
			-Denable-dbus=OFF \
			-Denable-ipv6=OFF \
			-Denable-jack=OFF \
			-Denable-ladspa=OFF \
			-Denable-libsndfile=OFF \
			-Denable-midishare=OFF \
			-Denable-opensles=OFF \
			-Denable-oboe=OFF \
			-Denable-network=OFF \
			-Denable-oss=OFF \
			-Denable-dsound=OFF \
			-Denable-wasapi=OFF \
			-Denable-waveout=OFF \
			-Denable-winmidi=OFF \
			-Denable-sdl3=OFF \
			-Denable-signalsmith=OFF \
			-Denable-pulseaudio=OFF \
			-Denable-pipewire=OFF \
			-Denable-readline=OFF \
			-Denable-threads=OFF \
			-Denable-openmp=OFF \
			-DCMAKE_BUILD_TYPE=Release \
			-DCMAKE_MSVC_RUNTIME_LIBRARY=MultiThreaded \
			-DCMAKE_OSX_DEPLOYMENT_TARGET=12.0 \
			"-DCMAKE_OSX_ARCHITECTURES=${ARCHS}" \
			-DCMAKE_INSTALL_PREFIX=${PREFIX} \
			&& \
		cmake --build . --config Release && \
		cmake --install . --config Release --prefix ${PREFIX}
	fi
}

setup && install_fluidsynth





