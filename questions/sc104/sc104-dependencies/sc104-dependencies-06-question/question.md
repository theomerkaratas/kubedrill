A subchart needs the value `global.domain`. Where should the parent set it?

- [ ] Under the subchart's name only, such as `redis:`
- [ ] In `Chart.lock`, next to the digest of the subchart
- [x] Under `global:` in the values of the parent chart
- [ ] In the subchart's templates, next to each use

---

`global` is passed to every subchart.
