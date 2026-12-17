Why is it a bad idea to use `email` as a label on a request counter?

- [x] Every address creates a new time series, so cardinality grows without bound
- [ ] Counters cannot have labels
- [ ] Labels cannot contain the @ character
- [ ] Prometheus encrypts label values

---

Labels should have a small, bounded set of values.
