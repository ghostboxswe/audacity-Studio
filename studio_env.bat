@echo off
call "C:\Program Files\Microsoft Visual Studio\18\Community\VC\Auxiliary\Build\vcvars64.bat" >nul
set "CMAKE_PREFIX_PATH=C:\Qt\6.10.3\msvc2022_64"
set "PATH=C:\Qt\6.10.3\msvc2022_64\bin;%PATH%"
cd /d "%~dp0"
%*
