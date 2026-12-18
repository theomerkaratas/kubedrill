What is the minimum you need in the range of rate(x[1m]) to get a result?

- [ ] At least ten samples inside the range, so that the trend can be calculated well
- [x] At least two samples inside the range for each series
- [ ] Exactly one sample inside the range, as rate uses the newest one of them
- [ ] The range must equal the evaluation interval, or the query returns an empty result

---

As a rule of thumb, make the range at least four times the scrape interval so that a missed scrape does not leave a gap.
