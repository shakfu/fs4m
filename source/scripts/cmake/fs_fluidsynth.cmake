# the exported target carries include dirs, the platform library name
# (libfluidsynth-3.lib on windows) and, for static builds, transitive deps
if(BUILD_STATIC)
	# never fall back to a shared install
	find_package(FluidSynth 2.6 CONFIG REQUIRED
		PATHS ${CMAKE_BINARY_DIR}/thirdparty/install NO_DEFAULT_PATH)
else()
	find_package(FluidSynth 2.6 CONFIG REQUIRED HINTS ${local_prefix})
endif()
