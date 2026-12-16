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
- Duration: 1m 3s
- pip cache status: Cache not found
- Docker cache: 0% cached

### Warm run

- Workflow run: [#3 (`8674f7f`)](https://github.com/k-fedortsova/catshop-labs/actions/runs/46774377753)
- Duration: 49s
- pip cache: Hit
- Docker cache: 38% cached

### Saving

- Time saved: 14s
- Improvement: approximately 22.2%

## Observation

The warm run restored cached pip dependencies and reused Docker build layers. The overall workflow duration decreased from 1m 3s to 49s.
