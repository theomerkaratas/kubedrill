Which function estimates the 95th percentile from a classic histogram?

- [ ] `avg(x_bucket) * 0.95`, which takes the mean of all of the buckets and scales it
- [x] `histogram_quantile(0.95, sum by (le) (rate(x_bucket[5m])))`
- [ ] `quantile_over_time(95, x_sum[5m])`, which takes the 95th percentile of the sums
- [ ] `topk(0.95, x_count)`, which returns the top 95 percent of the counts of a series

---

The `le` label must survive the aggregation, because it holds the bucket boundaries.
