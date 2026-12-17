What is an important difference between a summary and a classic histogram?

- [x] Summary quantiles are calculated in the client and cannot be meaningfully aggregated across instances
- [ ] Histograms cannot have labels
- [ ] Summaries are calculated by Alertmanager
- [ ] Histograms only work with integers

---

Bucket counts can be summed across instances first, and a quantile computed afterwards. Precomputed quantiles cannot.
