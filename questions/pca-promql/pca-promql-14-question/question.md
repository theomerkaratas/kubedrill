Which label must be kept when aggregating classic histogram buckets for `histogram_quantile`?

- [ ] `job`
- [ ] `instance`
- [x] `le`
- [ ] `quantile`

---

For example `histogram_quantile(0.9, sum by (le) (rate(x_bucket[5m])))`.
