# Lab: Deploy Sample App to kind

Prereqs: Run task "K8s: Create kind cluster".

Steps:

1. Build the image locally: Run task "Docker: Build sample".
2. Apply manifests: Run task "K8s: Deploy sample".
3. Port-forward or use Ingress:
   - Port-forward: `kubectl -n demo port-forward svc/sample-app 8080:80`
   - Ingress: After applying `ingress-kind.yaml`, open http://localhost:8080/

Verify:

- `kubectl -n demo get pods -w`
- curl http://localhost:8080/
