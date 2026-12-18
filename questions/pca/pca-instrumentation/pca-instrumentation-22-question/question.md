How long does the Pushgateway keep the metrics pushed to it?

- [ ] For 5 minutes
- [x] Until they are deleted, it does not expire them by itself
- [ ] For one scrape
- [ ] Until the pushing job restarts

---

That is why stale pushed metrics must be cleaned up, and why it only suits service-level batch jobs.
