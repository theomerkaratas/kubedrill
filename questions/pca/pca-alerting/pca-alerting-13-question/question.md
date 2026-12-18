What does `group_interval` control?

- [ ] How often the rules of the groups are evaluated by Prometheus on its own schedule
- [x] How long to wait before notifying about new alerts added to a group that was already notified
- [ ] The retention of the TSDB that holds the samples which the alerts are based on
- [ ] The timeout of a scrape of a target, after which its series are marked stale

---

repeat_interval, in contrast, is for re-sending an unchanged group.
