# PromQL Queries

The following queries use PromQL to monitor application performance and compare the Integration and Production environments. All queries filter metrics using the `student` label.

## 1. HTTP 5xx Error Rate by Environment

**Question:** How frequently does each environment produce server-side errors?

**PromQL:**

```promql
sum by (env) (
  rate(app_errors_total{student="k-fedortsova"}[5m])
)
```

**Observed result:**

| Environment | Error rate |
|---|---:|
| Integration | 0 errors/second |
| Production | 0 errors/second |

**Interpretation:**

At the time of the query, neither environment was producing new HTTP 5xx errors during the evaluated five-minute window.

To verify that the error counter works, I intentionally generated an HTTP 500 response in each environment. The `increase()` query confirmed one recorded error in Integration and one in Production:

```promql
sum by (env) (
  increase(app_errors_total{student="k-fedortsova"}[5m])
)
```

The observed result was 1 for both environments. The difference between the two queries is that `increase()` counts errors over the window, while `rate()` measures the average number of errors per second.

## 2. 95th Percentile Request Latency by Environment

**Question:** Which environment has higher request latency at the 95th percentile?

**PromQL:**

```promql
histogram_quantile(
  0.95,
  sum by (le, env) (
    rate(app_request_seconds_bucket{student="k-fedortsova"}[5m])
  )
)
```

**Observed graph statistics:**

| Statistic | Integration | Production |
|---|---:|---:|
| Minimum | 0.00475 s | 0.00475 s |
| Median | 0.005 s | 0.005 s |
| Maximum | 0.04363 s | 0.02238 s |
| Latest | 0.005 s | 0.0055 s |

**Interpretation:**

Integration reached a higher maximum p95 latency (43.63 ms) than Production (22.38 ms). However, the median and latest values were very similar. This suggests that the higher Integration latency was temporary rather than a constant difference.

The histogram uses predefined buckets. The p95 value is estimated through interpolation between bucket boundaries, so it is not an exact measurement of an individual request.

## 3. Request Rate by Environment

**Question:** How does request traffic differ between Integration and Production?

**PromQL:**

```promql
sum by (env) (
  rate(app_requests_total{student="k-fedortsova"}[5m])
)
```

**Observed graph statistics:**

| Statistic | Integration | Production |
|---|---:|---:|
| Minimum | 0 | 0.06667 |
| Median | 0.06667 | 0.06667 |
| Maximum | 0.17 | 0.1717 |
| Latest | 0.06667 | 0.09697 |

**Interpretation:**

Both environments reached a similar maximum request rate. Production had a higher latest request rate than Integration.

This query helps compare incoming application traffic and understand whether the environments are receiving different amounts of workload.

