What does *cardinality* mean for a metrics system?

- [ ] The number of Prometheus replicas that scrape the same targets in a cluster
- [ ] The precision of a sample value, which is stored as a 64-bit floating point number
- [x] The number of unique time series, driven by label value combinations
- [ ] The number of samples scraped per second from all of the targets of a server

---

Every unique combination of metric name and label values is its own series. A label like `user_id` makes cardinality explode.
