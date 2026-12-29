@echo off
setlocal enabledelayedexpansion
color 0A
echo.
echo  ==========================================
echo   ATLAS  --  Startup Setup
echo  ==========================================
echo.

set "ATLAS_PATH=C:\Users\Asus\Desktop\Atlas Iron Habit\Atlas Iron Habit.exe"

if not exist "%ATLAS_PATH%" (
  echo  [ERROR] Could not find Atlas at:
  echo          %ATLAS_PATH%
  echo.
  echo  Make sure the .exe is still in that location.
  echo.
  pause
  exit /b 1
)

set "STARTUP=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup"
set "SHORTCUT=%STARTUP%\Atlas.lnk"

powershell -NoProfile -Command "$ws = New-Object -ComObject WScript.Shell; $s = $ws.CreateShortcut('%SHORTCUT%'); $s.TargetPath = '%ATLAS_PATH%'; $s.Description = 'Atlas — Personal Dashboard'; $s.Save()"

if exist "%SHORTCUT%" (
  echo  [OK]  Done! Atlas will now open every time
  echo        you start Windows.
  echo.
  echo  To remove it later:
  echo  Press Win+R, type shell:startup, delete Atlas.lnk
) else (
  echo  [ERROR] Could not create the shortcut.
  echo  Try right-clicking this file and choosing
  echo  "Run as administrator".
)

echo.
pause
