What does `count by (job) (up == 0)` return?

- [x] The number of targets that are down, per job
- [ ] The uptime of each job in seconds, which is calculated from the series that are down
- [ ] 1 for every job, as the count of a comparison always returns one value
- [ ] The number of targets in total, per job, whether they are up or down

---

The comparison filters to down targets first, then count counts them.
