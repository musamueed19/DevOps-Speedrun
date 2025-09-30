# Lab: GitHub Actions Node CI

Goal: Build and test the sample Node app on push PR.

Steps:

1. Use the sample app in `02-docker/sample-app`.
2. Create `.github/workflows/ci.yml` with a Node 20 setup, npm ci, and a build step running `node -v`.
3. Cache npm using actions/cache.
4. Upload an artifact with the Dockerfile for inspection.

Solution is in `solutions/ci.yml`.
