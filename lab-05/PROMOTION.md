# Lab 05 promotion record

Fill this file with values from a successful GitHub Actions run. Do not guess or
copy placeholder values into the submission.

## Artifact promoted

- GHCR image: `<!-- paste the image repository -->`
- Immutable digest: `<!-- paste sha256:... from the resolve job -->`
- Build commit: `<!-- paste the Git SHA -->`

## Deployments

- Integration URL: `https://grizik.tech/<github-login>/integration/`
- Integration GitHub Deployment: `<!-- paste the deployment URL from Settings → Environments -->`
- Production URL: `https://grizik.tech/<github-login>/prod/`
- Production GitHub Deployment: `<!-- paste the deployment URL from Settings → Environments -->`
- Workflow run: `<!-- paste the successful Actions run URL -->`

## Runtime evidence

- Integration `/ready` config hash: `<!-- paste real hash -->`
- Production `/ready` config hash: `<!-- paste real hash -->`
- Integration `/version` digest: `<!-- paste real digest -->`
- Production `/version` digest: `<!-- paste real digest -->`
- Integration `/whoami` instance names: `<!-- paste both observed names -->`
- Production `/whoami` instance names: `<!-- paste both observed names -->`

The two configuration hashes should differ. The two image digests must match.
