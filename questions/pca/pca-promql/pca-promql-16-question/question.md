What does the `bool` modifier do in `up == bool 1`?

- [ ] Makes the query faster, since the series are compared as booleans by the engine
- [ ] Converts the labels of the series to booleans, and drops the ones that are false
- [x] Returns 0 or 1 for every series instead of filtering series out
- [ ] Negates the result of the comparison, so that the series which match are dropped

---

Without bool, series that do not match disappear.
