What does group_by: ['alertname', 'cluster'] do in a route?

- [ ] Alerts are sorted by the values of the labels in the notification that is sent
- [ ] Only alerts that have those labels are kept, and the others are dropped by the route
- [x] Alerts with the same values for those labels are sent together in one notification
- [ ] Alertmanager creates one silence per label, so that each of them can be paused

---

Grouping avoids a flood of messages when many similar alerts fire at once.
