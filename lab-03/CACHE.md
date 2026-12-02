# Cache Measurements

## Cache configuration

Used `actions/cache@v4` to cache pip dependencies and Docker BuildKit with the GitHub Actions cache backend (`type=gha`).

The pip cache key depends on:

- Python version and operating system
- `lab-03/requirements.txt`
- `lab-03/requirements-dev.txt`

## Measurements

### Cold run

- Workflow run: [#2 (`79a8766`)](https://github.com/k-fedortsova/catshop-labs/actions/runs/46773746229)
- pip cache status: Cache not found
- Docker cache: 0% cached
- Docker build duration: 20s

### Warm run

- Workflow run: [#3 (`8674f7f`)](https://github.com/k-fedortsova/catshop-labs/actions/runs/46774377753)
- pip cache status: Cache hit; successfully restored (~7 MB)
- Docker cache: 38% cached
- Docker build duration: 4s

## Observation

The warm run successfully restored cached pip dependencies and reused Docker build layers. The Docker build duration decreased from 20s to 4s.