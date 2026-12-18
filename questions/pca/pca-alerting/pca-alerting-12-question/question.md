What does `group_wait` control in Alertmanager?

- [ ] How long a silence lasts after it has been created by an operator
- [ ] How often Prometheus scrapes the targets that belong to a group of alerts
- [x] How long to wait before sending the first notification for a new group
- [ ] How long the alerts of a group are stored by Alertmanager after they resolve

---

It gives related alerts time to arrive so they go out together.
