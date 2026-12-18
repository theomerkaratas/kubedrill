Which series does a classic histogram named `req_duration_seconds` expose?

- [ ] `_total` only, which counts all of the observations of the histogram
- [ ] `_min`, `_max` and `_avg`, which are updated on each of the observations
- [x] `_bucket`, `_sum` and `_count`
- [ ] `_p50`, `_p95` and `_p99`, which are computed by the client library

---

Buckets are cumulative and labelled with `le`.
