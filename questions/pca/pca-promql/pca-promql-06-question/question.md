What is the difference between `rate` and `irate`?

- [ ] They are aliases, and both of them calculate the same result for all series
- [ ] `irate` works on gauges only, and `rate` works on counters only in the range
- [ ] `rate` ignores counter resets, and `irate` corrects for them in its last two samples
- [x] `irate` uses only the last two samples in the range, `rate` uses the whole range

---

`irate` reacts to short spikes. `rate` is smoother and the usual choice for alerts.
