@echo off
setlocal

set KCFG=03-kubernetes\kind-config.yaml

kind get clusters | findstr /i "^dev$" >nul
if errorlevel 1 (
  echo Creating kind cluster 'dev' with ports 8080/8443 exposed...
  kind create cluster --name dev --wait 120s --config %KCFG%
) else (
  echo kind cluster 'dev' already exists.
)

kubectl config use-context kind-dev >nul
kubectl get nodes

rem Install ingress-nginx if not present
kubectl -n ingress-nginx get deploy ingress-nginx-controller >nul 2>nul
if errorlevel 1 (
  echo Installing ingress-nginx...
  kubectl apply -f https://raw.githubusercontent.com/kubernetes/ingress-nginx/main/deploy/static/provider/kind/deploy.yaml
  echo Waiting for ingress controller to be ready...
  kubectl -n ingress-nginx rollout status deploy/ingress-nginx-controller --timeout=120s
) else (
  echo ingress-nginx already installed.
)

echo Access services via http://localhost:8080 after applying an Ingress.
exit /b 0
