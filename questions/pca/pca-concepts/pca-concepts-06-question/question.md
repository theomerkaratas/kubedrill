What does *cardinality* mean for a metrics system?

- [ ] The number of Prometheus replicas
- [ ] The precision of a sample value
- [x] The number of unique time series, driven by label value combinations
- [ ] The number of samples scraped per second

---

Every unique combination of metric name and label values is its own series. A label like `user_id` makes cardinality explode.
