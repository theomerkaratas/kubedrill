What does quantile_over_time(0.9, x[1h]) compute?

- [x] For each series, the 0.9 quantile of its values in the last hour
- [ ] The 90th percentile across all of the series at one moment in time, of the metric
- [ ] The 0.9 percent of the series with the highest values, in the last hour of data
- [ ] The average of the last 90 samples, for each of the series that has a value

---

histogram_quantile works on histogram buckets, quantile_over_time on raw sample values over time.
