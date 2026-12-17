What is the difference between `rate` and `irate`?

- [ ] They are aliases
- [ ] `irate` works on gauges only
- [ ] `rate` ignores counter resets
- [x] `irate` uses only the last two samples in the range, `rate` uses the whole range

---

`irate` reacts to short spikes. `rate` is smoother and the usual choice for alerts.
