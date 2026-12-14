# re-force after max-pretarget.cmake set 10.11: xcode 27 needs >= 12.0, and
# find_package try_compile checks (FindThreads) run with this value
set(CMAKE_OSX_DEPLOYMENT_TARGET "12.0" CACHE STRING "Minimum OS X deployment version" FORCE)

message(STATUS "local_prefix: ${local_prefix}")

include(${CMAKE_CURRENT_LIST_DIR}/fs_fluidsynth.cmake)

# max-posttarget.cmake links jitlib.lib on windows; its exported round()
# collides with the crt's (LNK2005), and no external uses jitter
set(Jitter_LIB "")

include_directories(
	"${MAX_SDK_INCLUDES}"
	"${MAX_SDK_MSP_INCLUDES}"
	"${MAX_SDK_JIT_INCLUDES}"
)

file(GLOB PROJECT_SRC
     "*.h"
	"*.c"
     "*.cpp"
)

add_library(
	${PROJECT_NAME}
	MODULE
	${PROJECT_SRC}
)

target_link_libraries(
	${PROJECT_NAME}
	PUBLIC
	FluidSynth::libfluidsynth
)
