@echo off
setlocal EnableExtensions

set "VER=1.2.1"
if exist VERSION (
    set /p VER=<VERSION
)

echo Building 64-bit plugin...
cmake -B build -S . -A x64
cmake --build build --config Release

echo Building 32-bit plugin...
cmake -B build32 -S . -A Win32
cmake --build build32 --config Release

echo Updating dist...
if not exist dist mkdir dist
copy /Y build\Release\apfs.wfx64 dist\apfs.wfx64
copy /Y build32\Release\apfs.wfx dist\apfs.wfx
copy /Y res\apfs.ico dist\apfs.ico
copy /Y pluginst.inf dist\pluginst.inf
copy /Y README.txt dist\README.txt
copy /Y README.md dist\README.md
copy /Y LICENSE dist\LICENSE
copy /Y apfs-fuse-src\LICENSE dist\LICENSE-GPL-2.0.txt
copy /Y THIRD_PARTY_LICENSES.md dist\THIRD_PARTY_LICENSES.md
copy /Y apfs-fuse-src\3rdparty\lzfse\LICENSE dist\LICENSE-lzfse.txt
copy /Y miniz-src\LICENSE dist\LICENSE-miniz.txt
copy /Y bzip2-src\COPYING dist\LICENSE-bzip2.txt

echo Creating zip package APFS_WFX-%VER%.zip...
if exist "APFS_WFX-%VER%.zip" del /F /Q "APFS_WFX-%VER%.zip"
powershell -NoProfile -Command "Compress-Archive -Path dist\* -DestinationPath 'APFS_WFX-%VER%.zip' -Force"

echo Build completed successfully!
