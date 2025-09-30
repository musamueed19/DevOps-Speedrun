# Sample App

- Run locally:
  - npm ci
  - npm start
- Build image:
  - docker build -t devspeedrun/sample-app:local .
- Test container:
  - docker run --rm -p 3000:3000 devspeedrun/sample-app:local
