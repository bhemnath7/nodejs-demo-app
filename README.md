# nodejs-demo-app

A minimal Node.js HTTP application with automated tests and a GitHub Actions pipeline that builds and publishes a Docker image to Docker Hub.

## Application

- `GET /` and `GET /health` return a JSON status response.
- Other paths return HTTP 404.
- The server listens on port `3000` by default; set `PORT` to change it.
- The app uses Node.js built-in modules and has no runtime dependencies.

## CI/CD workflow

`.github/workflows/main.yml` runs on pushes to `main`, pull requests targeting `main`, and manual dispatch:

1. Install Node.js 22 and dependencies with `npm ci`.
2. Run the application tests with `npm test`.
3. After tests pass on a push to `main`, build the Docker image and push `latest` and commit-specific tags to Docker Hub.
4. Pull the published `latest` image and smoke-test its `/health` endpoint.

The workflow requests read-only repository contents permission. Docker Hub credentials are read from GitHub Actions secrets and are never stored in the repository.

## Run locally

Requirements: Node.js 22 or newer and npm.

```sh
npm ci
npm test
npm start
```

Visit `http://localhost:3000/` or `http://localhost:3000/health`.

## Build and run with Docker

```sh
docker build -t nodejs-demo-app:local .
docker run --rm -p 3000:3000 nodejs-demo-app:local
```

Then visit `http://localhost:3000/health`.

## Configure Docker Hub publishing

1. Create a Docker Hub repository named `nodejs-demo-app` under your account.
2. Create a Docker Hub access token with the minimum permissions needed to push to that repository.
3. In the GitHub repository, open **Settings → Secrets and variables → Actions → New repository secret** and add:
   - `DOCKERHUB_USERNAME`: your Docker Hub username.
   - `DOCKERHUB_TOKEN`: the Docker Hub access token (not your account password).
4. Push a commit to `main` or run **Actions → Build and deploy → Run workflow**.

The deployment job will fail at Docker Hub login if these secrets are absent or invalid; test and build steps do not need Docker Hub credentials.

## Repository evidence

GitHub Actions run logs and Docker Hub tags provide the execution record after publishing. No screenshots are checked into this repository unless captured from an actual successful run.
