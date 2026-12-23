@echo off
setlocal
tasklist /FI "IMAGENAME eq Revit.exe" 2>nul | find /I "Revit.exe" >nul
if not errorlevel 1 (
  echo Revit is open. Save your work, close Revit, then run this file again.
  pause
  exit /b 1
)
for %%V in (2024 2025 2026 2027) do if exist "%APPDATA%\Autodesk\Revit\Addins\%%V\StructuralToolkit.addin" (
  del "%APPDATA%\Autodesk\Revit\Addins\%%V\StructuralToolkit.addin"
  echo Removed from Revit %%V
)
if exist "%APPDATA%\StructuralToolkit\hub" rmdir /S /Q "%APPDATA%\StructuralToolkit\hub"
echo Project settings are kept in %APPDATA%\StructuralToolkit\projects
pause
