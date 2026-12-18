Why can summary quantiles from several instances not be combined into one?

- [ ] Summaries have no labels, and so their series can't be selected by instance
- [x] Percentiles cannot be meaningfully averaged or summed
- [ ] Summaries are not scraped by Prometheus, only histograms and gauges are
- [ ] Summaries are stored as text in the TSDB, and so they can't be added up

---

Histogram buckets can be summed first and the quantile computed afterwards.
