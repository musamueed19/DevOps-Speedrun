@echo off
setlocal

for /f "delims=" %%v in ('powershell -NoProfile -Command "& {[Environment]::OSVersion.Version.Major}"') do set OSMajor=%%v
if not "%OSMajor%"=="10" (
  echo This script assumes Windows 10/11.
)

echo Downloading Terraform Windows AMD64 zip...
powershell -NoProfile -ExecutionPolicy Bypass -Command "& { iwr -useb https://releases.hashicorp.com/terraform/1.9.8/terraform_1.9.8_windows_amd64.zip -OutFile terraform.zip }"
if errorlevel 1 (
  echo Failed to download Terraform
  exit /b 1
)

echo Extracting...
powershell -NoProfile -ExecutionPolicy Bypass -Command "& { Expand-Archive -Path terraform.zip -DestinationPath . -Force }"
move /Y terraform.exe "%USERPROFILE%\bin\terraform.exe" >nul 2>nul
if errorlevel 1 (
  mkdir "%USERPROFILE%\bin" >nul 2>nul
  move /Y terraform.exe "%USERPROFILE%\bin\terraform.exe"
)

del terraform.zip 2>nul

echo Ensure %%USERPROFILE%%\bin is in PATH then restart terminal.
where terraform
exit /b 0
