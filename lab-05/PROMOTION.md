# Lab 05 promotion record

## Artifact promoted
- GHCR image: `ghcr.io/k-fedortsova/catshop-labs`
- Immutable digest: `sha256:74f0e8770d4901043fc84fbe5008acaed1528603472a5c0c8a959cfc3eefef4a`
- Published image tag: `2239d4e097e2965752a36731c1478fbdfa94624c`
- Build commit: `2239d4e097e2965752a36731c1478fbdfa94624c`

## Deployments
- Integration URL: https://grizik.tech/k-fedortsova/integration/
- Integration workflow run: https://github.com/k-fedortsova/catshop-labs/actions/runs/49961656430
- Integration deployment: Successful.
- Production URL: https://grizik.tech/k-fedortsova/prod/
- Production deployment: Pending.

## Runtime evidence
- Integration `/ready` config hash: `643635c0e2be5c08`
- Production `/ready` config hash: Pending.
- Integration `/version` digest: `sha256:74f0e8770d4901043fc84fbe5008acaed1528603472a5c0c8a959cfc3eefef4a`
- Integration `/version` commit SHA: `2239d4e097e2965752a36731c1478fbdfa94624c`
- Production `/version` digest: Pending.
- Integration `/whoami` instance names:
  - `catshop-lab-05-integration-app-0`
  - `catshop-lab-05-integration-app-1`
- Production `/whoami` instance names: Pending.

## Verification status
- Workflow run #18 completed successfully.
- Image build and publication succeeded.
- Immutable image digest resolution succeeded.
- Edge deployment succeeded.
- Integration deployment and endpoint verification succeeded.
- Integration `/version` confirms the exact digest and commit SHA from the build.
- Both integration replicas were observed receiving requests.
- Production deployment and runtime verification are pending.