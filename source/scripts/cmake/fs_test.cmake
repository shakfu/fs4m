# these dev programs use posix-only apis (unistd.h, mktemp)
if(WIN32)
	return()
endif()


string(REGEX REPLACE "(.*)/" "" THIS_FOLDER_NAME "${CMAKE_CURRENT_SOURCE_DIR}")
string(REPLACE "~" "_tilde" THIS_FOLDER_NAME "${THIS_FOLDER_NAME}")
project(${THIS_FOLDER_NAME})

message(STATUS "local_prefix: ${local_prefix}")

include(${CMAKE_CURRENT_LIST_DIR}/fs_fluidsynth.cmake)

set(CMAKE_RUNTIME_OUTPUT_DIRECTORY_RELEASE ${CMAKE_BINARY_DIR})

file(GLOB PROJECT_SRC
    "*.h"
	"*.c"
    "*.cpp"
)

add_executable(
	${PROJECT_NAME}
	${PROJECT_SRC}
)

target_link_libraries(
	${PROJECT_NAME}
	PUBLIC
	FluidSynth::libfluidsynth
)
