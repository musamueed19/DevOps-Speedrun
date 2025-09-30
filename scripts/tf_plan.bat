@echo off
setlocal

pushd 04-terraform\local-sandbox
terraform init -upgrade
if errorlevel 1 exit /b 1
terraform validate
if errorlevel 1 exit /b 1
terraform plan -out=tfplan
popd
exit /b 0
