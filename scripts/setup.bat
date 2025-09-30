@echo off
setlocal ENABLEDELAYEDEXPANSION

rem Verify core tools
set TOOLS=git docker kubectl kind terraform aws node
set MISSING=
for %%T in (%TOOLS%) do (
  where %%T >nul 2>nul
  if errorlevel 1 (
    echo [MISSING] %%T not found in PATH
    set MISSING=1
  ) else (
    echo [FOUND] %%T
    %%T --version 2>&1
  )
)
if defined MISSING (
  echo.
  echo One or more tools are missing. Please install the missing tools listed above.
  exit /b 1
)

rem Check Docker is running
docker info >nul 2>nul
if errorlevel 1 (
  echo Docker Desktop is not running. Please start Docker and re-run.
  exit /b 1
) else (
  echo [OK] Docker daemon reachable
)

rem Optionally create a local kind cluster if not exists
for /f "tokens=*" %%i in ('kind get clusters 2^>nul') do set HAS_KIND=1
if not defined HAS_KIND (
  echo Creating kind cluster 'dev'
  kind create cluster --name dev --wait 60s
) else (
  echo kind cluster already present. Skipping create.
)

kubectl cluster-info
kubectl get nodes -o wide

echo Setup complete.
exit /b 0
