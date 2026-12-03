cmake_minimum_required(VERSION 3.21)
project(FiretailCppSamples LANGUAGES CXX)

set(FIRETAIL_SDK_DIR "" CACHE PATH "Directory containing the Firetail C++ SDK include folder and library")

find_path(FIRETAIL_SDK_INCLUDE_DIR
    NAMES FiretailSDK/Firetail.h
    PATHS "${FIRETAIL_SDK_DIR}/include"
    NO_DEFAULT_PATH
)

find_file(FIRETAIL_SDK_LIBRARY
    NAMES FiretailSDK.lib libFiretailSDK.so libFiretailSDK.dylib
    PATHS "${FIRETAIL_SDK_DIR}"
    NO_DEFAULT_PATH
)

if(NOT FIRETAIL_SDK_INCLUDE_DIR OR NOT FIRETAIL_SDK_LIBRARY)
    message(FATAL_ERROR "FIRETAIL_SDK_DIR must contain the Firetail C++ SDK include folder and library")
endif()

add_library(FiretailSDK UNKNOWN IMPORTED)
set_target_properties(FiretailSDK PROPERTIES
    IMPORTED_LOCATION "${FIRETAIL_SDK_LIBRARY}"
    INTERFACE_INCLUDE_DIRECTORIES "${FIRETAIL_SDK_INCLUDE_DIR}"
)

add_library(FiretailCppSamples STATIC
    src/AdministrationSample.cpp
    src/AssetSample.cpp
    src/AuthenticationSample.cpp
    src/CatalogueSample.cpp
    src/IngestSample.cpp
    src/SampleConnection.cpp
)

target_include_directories(FiretailCppSamples PUBLIC include)

set_target_properties(FiretailCppSamples PROPERTIES
    CXX_STANDARD 17
    CXX_STANDARD_REQUIRED YES
    CXX_EXTENSIONS NO
)

target_link_libraries(FiretailCppSamples PUBLIC FiretailSDK)
