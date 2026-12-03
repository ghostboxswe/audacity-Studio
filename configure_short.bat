@echo off
call "C:\Program Files\Microsoft Visual Studio\18\Community\VC\Auxiliary\Build\vcvars64.bat" >nul
set "CMAKE_PREFIX_PATH=C:\Qt\6.10.3\msvc2022_64"
set "PATH=C:\Qt\6.10.3\msvc2022_64\bin;%PATH%"
cd /d C:\au4src
python -m cmake -S . -B C:\au4build -G Ninja -DCMAKE_BUILD_TYPE=Debug -DCMAKE_CXX_FLAGS=-DQT_QML_DEBUG -DCMAKE_EXPORT_COMPILE_COMMANDS=ON -DCMAKE_INSTALL_PREFIX=src/app %*
