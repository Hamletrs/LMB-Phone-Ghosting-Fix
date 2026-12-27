@echo off
setlocal
set "ROOT="
if not "%~2"=="" set "ROOT=%~2"
if not defined ROOT set /p "ROOT=LMB 0.9.1 folder (path without quotes): "
if not defined ROOT goto error
set "PF=%ROOT%\mods\LMBPhoneRR.dll"
set "SRC=%~dp0mods\LMBPhoneRR.dll"
powershell.exe -NoProfile -Command "if($env:ROOT -notmatch '^[a-zA-Z]:\\[^\x22\x25]+$' -or !(Test-Path -LiteralPath ($env:ROOT+'\mods') -PathType Container)){exit 1}" || goto error 
if /i "%~1"=="check" goto check
if /i "%~1"=="off" goto off
powershell.exe -NoProfile -Command "if($env:ROOT -notmatch '^[a-zA-Z]:\\[^\x22\x25]+$' -or !(Test-Path -LiteralPath ($env:ROOT+'\mods') -PathType Container)){exit 1}" || goto error
powershell.exe -NoProfile -Command "$ErrorActionPreference='Stop'; function FileDigest($p){[BitConverter]::ToString([Security.Cryptography.SHA256]::Create().ComputeHash([IO.File]::ReadAllBytes($p))).Replace('-','')}; if ((FileDigest ($env:ROOT+'\larp_runtime.dll')) -ne '329160E345C2B8D025B65918F0E7FD07BE59E6E6BE2550B690F10D418CC59810' -or (FileDigest $env:SRC) -ne 'BF77083892D1AE3C6C8B90DD4297DCF8071F8B117396B5E66C775AD91018BE2E'){exit 1}; if(Test-Path -LiteralPath $env:PF){if((FileDigest $env:PF) -ne (FileDigest $env:SRC)){exit 1}}else{[IO.File]::Copy($env:SRC,$env:PF)};if(!(Test-Path -LiteralPath ($env:PF+'.enable'))){[IO.File]::Copy($env:SRC+'.enable',$env:PF+'.enable')};if(!$?){exit 1}" || goto error
if not exist "%PF%.enable" goto error
if not exist "%PF%" goto error
echo Installed. Launch LMB with Ray Reconstruction enabled.
goto done
:off
if exist "%PF%.enable" del "%PF%.enable"
if exist "%PF%.enable" goto error
echo Disabled for the next launch.
goto done
:check
powershell.exe -NoProfile -Command "$log=Get-Content -LiteralPath ($env:ROOT+'\logs\play.log.err') -ErrorAction Stop; $setup=$log | Where-Object {$_ -match 'Ray Reconstruction set up'} | Select-Object -Last 1; if(!($log -match 'Mod LMBPhoneRR loaded|mod_name=LMBPhoneRR')){Write-Host 'Mod absent from latest log.'}else{Write-Host 'Mod loaded.'}; if($setup -match 'preset: 6\b'){Write-Host 'RR preset F (6) confirmed in latest log.'}elseif($setup -match 'preset: 5\b'){Write-Host 'RR preset E (5) still active.'}else{Write-Host 'RR preset unknown. Launch with RR enabled.'}; Write-Host $setup" || goto error
goto done
:error
echo Check the folder, runtime version, permissions and files.
if not defined PF_TEST pause
exit /b 1
:done
if not defined PF_TEST pause
exit /b 0
