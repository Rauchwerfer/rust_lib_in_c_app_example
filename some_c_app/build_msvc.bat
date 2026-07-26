@echo off
cls
set BUILD_DIR=build_msvc

REM Debug or Release there
set CONFIG=Debug

echo Cleaning previous build...
rmdir /S /Q %BUILD_DIR%

echo Creating build directory...
mkdir %BUILD_DIR%


echo Running CMake with GCC...
cmake -S . -B %BUILD_DIR% -G "Visual Studio 17 2022" -A x64

echo Building the project...
cmake --build %BUILD_DIR% --config %CONFIG%