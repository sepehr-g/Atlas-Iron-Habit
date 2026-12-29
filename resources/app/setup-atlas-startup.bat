@echo off
setlocal enabledelayedexpansion
color 0A
echo.
echo  ==========================================
echo   ATLAS  --  Startup Setup
echo  ==========================================
echo.

:: Atlas file path (already set to your location)
set "ATLAS_PATH=C:\Users\Asus\Desktop\Atlas Iron Habit\resources\app\index.html"

:: Check the file actually exists
if not exist "%ATLAS_PATH%" (
  echo  [ERROR] Could not find Atlas at:
  echo          %ATLAS_PATH%
  echo.
  echo  Make sure the file is still in that location
  echo  and try again.
  echo.
  pause
  exit /b 1
)

:: Create a shortcut in the Windows Startup folder
set "STARTUP=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup"
set "SHORTCUT=%STARTUP%\Atlas.lnk"

powershell -NoProfile -Command "$ws = New-Object -ComObject WScript.Shell; $s = $ws.CreateShortcut('%SHORTCUT%'); $s.TargetPath = '%ATLAS_PATH%'; $s.Description = 'Atlas — Personal Dashboard'; $s.IconLocation = 'shell32.dll,13'; $s.Save()"

if exist "%SHORTCUT%" (
  echo  [OK]  Done! Atlas will now open every time
  echo        you start Windows.
  echo.
  echo  To remove it later:
  echo  Press Win+R, type shell:startup, delete Atlas.lnk
) else (
  echo  [ERROR] Could not create the shortcut.
  echo  Try right-clicking the .bat file and choosing
  echo  "Run as administrator".
)

echo.
pause
