@echo off
setlocal
cd /d "%~dp0"
call "C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\Common7\Tools\VsDevCmd.bat" -arch=x64 -host_arch=x64 || exit /b 1
if not exist build mkdir build
cd build
cl /nologo /W4 /WX /O2 /MT /LD ..\Phone.cpp /link /OUT:LMBPhoneRR.dll /DYNAMICBASE /NXCOMPAT || exit /b 1
cl /nologo /W4 /WX /O2 /MT ..\Test.cpp /Fe:larp.exe || exit /b 1
if exist LMBPhoneRR.dll.enable del LMBPhoneRR.dll.enable
larp.exe e || exit /b 1
type nul > LMBPhoneRR.dll.enable
larp.exe f || exit /b 1
copy /y larp.exe Other.exe >nul
Other.exe e || exit /b 1
copy /y LMBPhoneRR.dll ..\..\mods\ >nul
copy /y LMBPhoneRR.dll.enable ..\..\mods\ >nul
