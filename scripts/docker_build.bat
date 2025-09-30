@echo off
setlocal

pushd 02-docker\sample-app
if errorlevel 1 (
  echo Sample app folder not found. Did the repo scaffold finish?
  exit /b 1
)

docker build -t devspeedrun/sample-app:local .
if errorlevel 1 exit /b 1

echo Image built: devspeedrun/sample-app:local
popd
exit /b 0
