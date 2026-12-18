What does `repeat_interval` control?

- [x] How long Alertmanager waits before it sends a notification again for alerts that still fire
- [ ] How often Prometheus scrapes the targets that the alert rules read their data from
- [ ] How long the silences that were created for an alert stay active before they expire
- [ ] How often the alert rules of a group are evaluated by the Prometheus server

---

`group_wait` is the delay before the first notification of a group, `group_interval` the delay for new alerts in it.
