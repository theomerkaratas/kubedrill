How long does the Pushgateway keep the metrics pushed to it?

- [ ] For 5 minutes after the last push, and then they are marked stale by the server
- [x] Until they are deleted, it does not expire them by itself
- [ ] For one scrape, and then they are removed from the memory of the Pushgateway
- [ ] Until the pushing job restarts, and then its group is replaced by the new one

---

That is why stale pushed metrics must be cleaned up, and why it only suits service-level batch jobs.
