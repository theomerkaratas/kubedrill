What does group_by: ['alertname', 'cluster'] do in a route?

- [ ] Alerts are sorted by the labels
- [ ] Only alerts with those labels are kept
- [x] Alerts with the same values for those labels are sent together in one notification
- [ ] Alertmanager creates one silence per label

---

Grouping avoids a flood of messages when many similar alerts fire at once.
