# Windows Dev Environment Setup

1. Install Docker Desktop (required)

- Start Docker Desktop and ensure it says "Running" before using docker commands.

2. Install tools

- Git: https://git-scm.com/download/win
- Node.js LTS: https://nodejs.org/
- AWS CLI v2: https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html
- kubectl: https://kubernetes.io/docs/tasks/tools/
- kind: Run VS Code task "Install: kind (Windows)" or download from https://kind.sigs.k8s.io/
- Terraform: Run VS Code task "Install: Terraform (Windows)" or download from https://developer.hashicorp.com/terraform/downloads

3. Ensure %USERPROFILE%\bin is in PATH

- Open Start → Environment Variables → Edit environment variables for your account
- Add: %USERPROFILE%\bin
- Restart VS Code/terminal.

4. Verify

- Run task: Setup: Verify & Bootstrap

Troubleshooting

- If docker build fails with pipe not found, start Docker Desktop.
- If kind not found, run the install task and then restart terminal.
- If Terraform not found, run the install task and then restart terminal.
