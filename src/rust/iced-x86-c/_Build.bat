@echo off
cls

::SET CARGO_TARGET_DIR=C:\tmp\targets\myapp64
::SET RELEASE_DIR=%CARGO_TARGET_DIR%\release

::_Clean.bat
::Pause

echo Building x64, Release
cargo build --release
echo Building x64, Debug
cargo build

echo Building x86, Release
cargo build --target i686-pc-windows-msvc --release
echo Building x86, Debug
cargo build --target i686-pc-windows-msvc

echo Release DLLs as distributed: target\dist\Iced.dll (x86), target\dist\Iced64.dll (x64)
if not exist target\dist mkdir target\dist
copy /y target\i686-pc-windows-msvc\release\Iced.dll target\dist\Iced.dll >nul
copy /y target\release\Iced.dll target\dist\Iced64.dll >nul

pause