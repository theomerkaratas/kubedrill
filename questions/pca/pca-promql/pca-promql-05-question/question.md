Which function estimates the 95th percentile from a classic histogram?

- [ ] `avg(x_bucket) * 0.95`
- [x] `histogram_quantile(0.95, sum by (le) (rate(x_bucket[5m])))`
- [ ] `quantile_over_time(95, x_sum[5m])`
- [ ] `topk(0.95, x_count)`

---

The `le` label must survive the aggregation, because it holds the bucket boundaries.
