What is an important difference between a summary and a classic histogram?

- [x] Summary quantiles are calculated in the client and cannot be meaningfully aggregated across instances
- [ ] Histograms cannot have labels, but summaries can have as many labels as you want
- [ ] Summaries are calculated by Alertmanager, from the samples that Prometheus sends it
- [ ] Histograms only work with integers, and summaries can also hold floating point values

---

Bucket counts can be summed across instances first, and a quantile computed afterwards. Precomputed quantiles cannot.
