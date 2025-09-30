@echo off
setlocal

powershell -NoProfile -ExecutionPolicy Bypass -Command "& { iwr -useb https://kind.sigs.k8s.io/dl/v0.24.0/kind-windows-amd64.exe -OutFile kind.exe }"
if errorlevel 1 (
  echo Failed to download kind
  exit /b 1
)
move /Y kind.exe "%USERPROFILE%\bin\kind.exe" >nul 2>nul
if errorlevel 1 (
  echo Creating %%USERPROFILE%%\bin and moving executable...
  mkdir "%USERPROFILE%\bin" >nul 2>nul
  move /Y kind.exe "%USERPROFILE%\bin\kind.exe"
)

echo Ensure %%USERPROFILE%%\bin is in your PATH, then restart the terminal.
where kind
exit /b 0
