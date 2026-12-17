Which function fits the growth of a counter over the last hour as a total count?

- [ ] `avg(x_total)`
- [x] `increase(x_total[1h])`
- [ ] `delta(x_total[1h])`
- [ ] `deriv(x_total[1h])`

---

increase handles counter resets. delta is for gauges.
