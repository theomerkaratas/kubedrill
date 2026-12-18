What does quantile_over_time(0.9, x[1h]) compute?

- [x] For each series, the 0.9 quantile of its values in the last hour
- [ ] The 90th percentile across all series at one moment
- [ ] The 0.9 percent of the series with the highest values
- [ ] The average of the last 90 samples

---

histogram_quantile works on histogram buckets, quantile_over_time on raw sample values over time.
