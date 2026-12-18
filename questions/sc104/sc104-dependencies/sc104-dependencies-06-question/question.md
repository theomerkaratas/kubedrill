A subchart needs the value `global.domain`. Where should the parent set it?

- [ ] Under the subchart's name only
- [ ] In `Chart.lock`
- [x] Under `global:` in the parent's values
- [ ] In the subchart's templates

---

`global` is passed to every subchart.
