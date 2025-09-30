# DevOps Zero → Hero Speedrun

A single workspace to learn and practice DevOps end-to-end: Git, CI/CD, Docker, Kubernetes, Terraform, and AWS. Structured in modules with hands-on labs and real-life projects.

## How this repo is organized

- 00-foundations — tooling, shell, YAML, networking basics
- 01-git-and-ci — Git essentials, GitHub Actions CI pipelines
- 02-docker — images, multi-stage builds, Compose, registries
- 03-kubernetes — manifests, Helm, k3d/kind, EKS intro
- 04-terraform — HCL basics to modules, workspaces, remote state
- 05-aws — IAM, VPC, EC2, ECR/EKS, S3, CloudWatch
- 06-projects — real-life portfolio projects tying it all together

Each module has:

- syllabus.md — topics and outcomes
- labs/ — small guided exercises with solutions
- notes.md — your own notes area

## Quick start

1. Install core tools (Windows):

- Git: https://git-scm.com/download/win
- Docker Desktop: https://www.docker.com/products/docker-desktop
- kubectl: https://kubernetes.io/docs/tasks/tools/
- kind: https://kind.sigs.k8s.io/ (or use VS Code task "Install: kind (Windows)")
- Terraform: https://developer.hashicorp.com/terraform/downloads (or use VS Code task "Install: Terraform (Windows)")
- AWS CLI v2: https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html
- Node.js LTS (for some demos): https://nodejs.org/

2. Start Docker Desktop and wait until it shows "Running".

3. Open this folder in VS Code. Recommended extensions will prompt to install.

4. Run the setup task to verify tools and bootstrap a local cluster:

- Terminal → Run Task → Setup: Verify & Bootstrap

5. Build and deploy the local sample app:

- Terminal → Run Task → Docker: Build sample
- Terminal → Run Task → K8s: Create kind cluster (if not already)
- Terminal → Run Task → K8s: Deploy sample
- Optional: Terminal → Run Task → K8s: Apply Ingress, then open http://localhost:8080

## Learning flow

Follow modules in order. Each lab has a README and an answer key. Do the lab first, then peek at solutions.

## Projects

See 06-projects for capstone apps with CI/CD, Docker, K8s, Terraform, AWS.

Happy shipping! 🚀
