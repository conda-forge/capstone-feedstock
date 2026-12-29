@echo on

mkdir build
cd build

:: cstool is packaged separately. Don't build it for libcapstone, as capstone's
:: CMake config would otherwise reference the missing cstool.exe
set "BUILD_CSTOOL=ON"
if "%PKG_NAME%" == "libcapstone" set "BUILD_CSTOOL=OFF"

:: from https://github.com/capstone-engine/capstone/blob/5.0.6/bindings/python/setup.py#L146
cmake -G Ninja ^
    -DCMAKE_BUILD_TYPE=Release ^
    -DCMAKE_INSTALL_PREFIX="%LIBRARY_PREFIX%" ^
    -DBUILD_SHARED_LIBS=ON ^
    -DBUILD_STATIC_LIBS=OFF ^
    -DCAPSTONE_BUILD_TESTS=OFF ^
    -DCAPSTONE_BUILD_CSTOOL=%BUILD_CSTOOL% ^
    ..
if %ERRORLEVEL% neq 0 exit 1

cmake --build .
if %ERRORLEVEL% neq 0 exit 1

cmake --install .
if %ERRORLEVEL% neq 0 exit 1
