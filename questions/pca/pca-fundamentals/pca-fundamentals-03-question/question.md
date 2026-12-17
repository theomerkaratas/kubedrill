What is the value of the `up` series when a scrape fails?

- [ ] The series is deleted immediately
- [ ] -1
- [x] 0
- [ ] 1

---

Prometheus records `up` for every scrape: 1 on success, 0 on failure.
