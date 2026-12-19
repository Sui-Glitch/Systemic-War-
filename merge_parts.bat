@echo off
setlocal
cd /d "%~dp0"
set "OUT=systemic-war-cn-0.6440-r5-overlay.zip"
if exist "%OUT%" goto show
echo Merging parts...
copy /b "systemic-war-cn-0.6440-r5-overlay.zip.part01" + "systemic-war-cn-0.6440-r5-overlay.zip.part02" + "systemic-war-cn-0.6440-r5-overlay.zip.part03" + "systemic-war-cn-0.6440-r5-overlay.zip.part04" + "systemic-war-cn-0.6440-r5-overlay.zip.part05" + "systemic-war-cn-0.6440-r5-overlay.zip.part06" + "systemic-war-cn-0.6440-r5-overlay.zip.part07" "%OUT%" >nul
if errorlevel 1 (
  echo Merge failed. Make sure all 7 part files are in this folder.
  pause
  exit /b 1
)
:show
echo.
echo Merged file: %cd%\%OUT%
echo SHA256 (compare with README.md / SHA256SUMS.txt):
certutil -hashfile "%OUT%" SHA256
echo.
echo Next step: extract the POB_Data folder from that zip into your game root.
echo Game root = the folder containing POB.exe and build.info.
pause
