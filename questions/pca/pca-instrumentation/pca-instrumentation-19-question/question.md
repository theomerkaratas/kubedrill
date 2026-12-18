How should you choose the buckets of a classic latency histogram?

- [x] Around the values that matter to you, including your SLO threshold
- [ ] By alphabetical order of the names, so that they are stable between versions
- [ ] Always exactly two buckets, one for fast requests and one for slow requests
- [ ] One bucket per request, so that the exact value of each one can be read back

---

Accuracy of histogram_quantile depends on the bucket boundaries.
