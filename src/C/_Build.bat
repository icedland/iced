@echo off
setlocal
rem Builds the C samples with MSVC into Samples\Bin\x86 and Samples\Bin\x64.
rem Needs the DLLs of ..\rust\iced-x86-c (its _Build.bat: cargo build --release, also for i686-pc-windows-msvc).
rem Iced.h is written by that cargo build, IcedEnums.h by the generator (csharp\Intel\Generator: -l c).
cd /d "%~dp0"
for /f "usebackq delims=" %%i in (`"%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe" -latest -property installationPath`) do set "VS=%%i"
if not defined VS ( echo Visual Studio not found & exit /b 1 )
set "RUST=..\rust\iced-x86-c\target"
call :build x86 Iced "%RUST%\i686-pc-windows-msvc\release\Iced.dll" || exit /b 1
call :build x64 Iced64 "%RUST%\release\Iced.dll" || exit /b 1
exit /b 0

rem :build <machine> <dll name> <dll from cargo>
:build
setlocal
call "%VS%\VC\Auxiliary\Build\vcvarsall.bat" %1 >nul 2>nul || exit /b 1
set "OUT=Samples\Bin\%1"
if not exist "%OUT%\obj" mkdir "%OUT%\obj"
copy /y "%~3" "%OUT%\%2.dll" >nul || ( echo %~3 missing & exit /b 1 )
rem Import library for the DLL under its distributed name
lib /nologo /def:Iced.def /name:%2.dll /machine:%1 /out:"%OUT%\%2.lib" >nul || exit /b 1
for /d %%s in (Samples\*) do if exist "%%s\%%~nxs.c" (
  cl /nologo /W4 /WX /I. /Fo"%OUT%\obj\\" /Fe"%OUT%\%%~nxs.exe" "%%s\%%~nxs.c" "%OUT%\%2.lib" || ( echo %1: %%~nxs failed & exit /b 1 )
)
echo %1: OK
exit /b 0
