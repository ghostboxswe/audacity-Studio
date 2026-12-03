@echo off
call "C:\Program Files\Microsoft Visual Studio\18\Community\VC\Auxiliary\Build\vcvars64.bat" >nul
set "PATH=C:\Qt\6.10.3\msvc2022_64\bin;%PATH%"
cd /d C:\au4src
python -m cmake --build C:\au4build --parallel %*
