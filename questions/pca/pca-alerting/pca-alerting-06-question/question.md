What decides which receiver gets an alert?

- [ ] The value of the sample, which is matched against the thresholds of each receiver
- [ ] The alphabetical order of the receivers in the configuration file of Alertmanager
- [ ] The dashboard in Grafana that shows the alert to the people who are on call
- [x] The routing tree, by matching the alert's labels

---

Alertmanager walks the `route` tree and matches labels such as `team` or `severity`.
