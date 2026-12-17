What does `repeat_interval` control?

- [x] How long Alertmanager waits before sending a notification again for alerts that are still firing
- [ ] How often Prometheus scrapes
- [ ] How long silences last
- [ ] How often rules are evaluated

---

`group_wait` is the delay before the first notification of a group, `group_interval` the delay for new alerts in it.
