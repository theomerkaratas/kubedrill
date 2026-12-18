Why is it a bad idea to use `email` as a label on a request counter?

- [x] Every address creates a new time series, so cardinality grows without bound
- [ ] Counters cannot have labels, because they only hold a single value for each series
- [ ] Labels cannot contain the @ character, as it is reserved for the matchers of PromQL
- [ ] Prometheus encrypts the values of labels, so that the addresses cannot be searched

---

Labels should have a small, bounded set of values.
