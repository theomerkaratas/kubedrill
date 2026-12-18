Where do you put a link to the runbook for an alert?

- [ ] In `external_labels`, so that every alert of the server carries the link
- [x] In the rule's `annotations`
- [ ] In the metric name, so that the link is shown next to every sample
- [ ] In `scrape_configs`, next to the job that produces the metric of the rule

---

Annotations carry descriptive text. Labels identify and route the alert.
