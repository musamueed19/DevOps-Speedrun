@echo off
setlocal

rem Load local image into kind cluster so it can be used by the Deployment
kind load docker-image devspeedrun/sample-app:local --name dev

kubectl apply -f 03-kubernetes\manifests\namespace.yaml
kubectl apply -f 03-kubernetes\manifests\deployment.yaml
kubectl apply -f 03-kubernetes\manifests\service.yaml

kubectl -n demo get pods,svc -o wide
exit /b 0
