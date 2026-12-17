You want an alert expression that fires when a job has no series at all. Which function helps?

- [ ] `resets()`
- [ ] `changes()`
- [ ] `clamp_min()`
- [x] `absent()`

---

`absent(up{job="api"})` returns 1 only when the selector matches nothing.
