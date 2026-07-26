@echo off
cls
set BUILD_DIR=build_gnu

REM Debug or Release there
set CONFIG=Debug

echo Cleaning previous build...
rmdir /S /Q %BUILD_DIR%

echo Creating build directory...
mkdir %BUILD_DIR%


echo Running CMake with GCC...
cmake -S . -B %BUILD_DIR% -G "Ninja" -DCMAKE_C_COMPILER=gcc -DCMAKE_BUILD_TYPE=%CONFIG%

echo Building the project...
cmake --build %BUILD_DIR%