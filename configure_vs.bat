@echo off
call "C:\Program Files\Microsoft Visual Studio\18\Community\VC\Auxiliary\Build\vcvars64.bat" >nul
set "CMAKE_PREFIX_PATH=C:\Qt\6.10.3\msvc2022_64"
set "PATH=C:\Qt\6.10.3\msvc2022_64\bin;%PATH%"
cd /d "%~dp0"
cmake -S . -B build\studio-vs -G "Visual Studio 18 2026" -A x64 -DCMAKE_PREFIX_PATH=C:\Qt\6.10.3\msvc2022_64 -DCMAKE_INSTALL_PREFIX=src/app -DCMAKE_BUILD_TYPE=Debug %*
