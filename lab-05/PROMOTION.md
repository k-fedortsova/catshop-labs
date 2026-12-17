# Lab 05 promotion record

## Artifact promoted
- GHCR image: `ghcr.io/k-fedortsova/catshop-labs`
- Immutable image digest: `sha256:a52befba2bdad4d69b5b7d6ccfbed37f7738c13908ccf5579ad445f194983624`
- Build commit SHA: `6e5637991d38b60015ccf3b5ce6ae6142ea10493`

## Deployments
- Integration URL: https://grizik.tech/k-fedortsova/integration/
- Integration workflow run: https://github.com/k-fedortsova/catshop-labs/actions/runs/49961656430
- Integration deployment: Successful.
- Production URL: https://grizik.tech/k-fedortsova/prod/
- Production workflow run: https://github.com/k-fedortsova/catshop-labs/actions/runs/49961656430
- Production deployment: Successful.

## Runtime evidence

### Integration
- `/ready` config hash: `643635c0e2be5c08`
- `/version` digest: `sha256:a52befba2bdad4d69b5b7d6ccfbed37f7738c13908ccf5579ad445f194983624`
- `/version` commit SHA: `6e5637991d38b60015ccf3b5ce6ae6142ea10493`
- `/whoami` instance names:
  - `catshop-lab-05-integration-app-0`
  - `catshop-lab-05-integration-app-1`

### Production
- `/ready` config hash: `3925e1ce46ea7399`
- `/ready` status: `ready: true`
- `/ready` database: `postgres`
- `/version` digest: `sha256:a52befba2bdad4d69b5b7d6ccfbed37f7738c13908ccf5579ad445f194983624`
- `/version` commit SHA: `6e5637991d38b60015ccf3b5ce6ae6142ea10493`
- `/whoami` instance names:
  - `catshop-lab-05-prod-app-0`
  - `catshop-lab-05-prod-app-1`

## Verification status
- Workflow run completed successfully.
- Image build and publication succeeded.
- Immutable image digest resolution succeeded.
- Edge deployment succeeded.
- Integration deployment and endpoint verification succeeded.
- Production deployment and endpoint verification succeeded.
- Both environments use the exact same immutable image digest and commit SHA.
- Integration and production `/ready` endpoints reported healthy PostgreSQL-backed applications.
- Both integration replicas were observed receiving requests.
- Both production replicas were observed receiving requests.
- Production `/health`, `/ready`, `/version`, and `/whoami` returned HTTP 200.
- Ten consecutive production `/version` requests returned HTTP 200.
- The live grader passed.

## Promotion conclusion
The same immutable GHCR image was successfully promoted from integration to production. Runtime verification confirms that both environments run digest `sha256:a52befba2bdad4d69b5b7d6ccfbed37f7738c13908ccf5579ad445f194983624`, built from commit `6e5637991d38b60015ccf3b5ce6ae6142ea10493`. Environment-specific configuration and PostgreSQL databases remain separate.
