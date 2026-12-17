Fifty Pods of one service fail at once and you want a single notification. Which Alertmanager feature do you use?

- [ ] Relabeling
- [ ] Federation
- [x] Grouping
- [ ] Silences

---

`group_by` combines alerts that share the listed labels into one notification.
