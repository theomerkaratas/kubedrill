What decides which receiver gets an alert?

- [ ] The value of the sample
- [ ] The alphabetical order of receivers
- [ ] The dashboard that shows it
- [x] The routing tree, by matching the alert's labels

---

Alertmanager walks the `route` tree and matches labels such as `team` or `severity`.
