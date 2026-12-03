# Firetail for C++ samples

These C++17 samples demonstrate common Firetail SDK workflows.

## Requirements

- CMake 3.21 or later
- A C++17 compiler
- The Firetail C++ SDK package

## Build

Extract the SDK package and set `FIRETAIL_SDK_DIR` to the directory containing the `include` folder and Firetail SDK library. 

For example:

```console
cmake -S . -B build -DFIRETAIL_SDK_DIR="C:\FiretailSDK\Dynamic\Win64\Release"
cmake --build build --config Release
```

On Linux and OS X, set the corresponding extracted platform directory as needed. 

When using the dynamic SDK, ensure the Firetail shared library is available to your application at runtime.