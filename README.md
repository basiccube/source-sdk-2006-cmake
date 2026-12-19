# Source SDK 2006 - CMake Edition

Source SDK 2006, except that it's built with CMake and Visual Studio 2022.

## Building

You'll need Visual Studio 2022 (or 2026) with the `Desktop development with C++` workload, as well as `C++ CMake tools for Windows`.

Before building, once CMake's initial configuration is done, open the cache (`CMakeCache.txt` in the build directory) and edit the `BUILD_*` options to what you need (set `BUILD_GAME_EPISODIC` to ON if you need ep1 binaries for example).