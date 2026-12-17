Which query returns the value a metric had one hour ago?

- [x] `node_load1 offset 1h`
- [ ] `node_load1[1h]`
- [ ] `previous(node_load1, 1h)`
- [ ] `node_load1 - 1h`

---

The `offset` modifier shifts the evaluation time of a selector.
