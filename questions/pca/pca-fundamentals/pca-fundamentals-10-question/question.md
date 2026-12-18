What does a recording rule do?

- [ ] Backs up the TSDB to a remote bucket, at the interval that you configure
- [ ] Records every query that users run, so that slow ones can be found later
- [ ] Sends notifications to Slack when the result of an expression is not empty
- [x] Evaluates a PromQL expression on a schedule and stores the result as new series

---

Recording rules precompute expensive or frequently used expressions.
