@echo off
setlocal

kubectl apply -f 03-kubernetes\manifests\ingress-kind.yaml
kubectl -n demo get ingress

echo If kind was created with ports mapped, open: http://localhost:8080/
exit /b 0
