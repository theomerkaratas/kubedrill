Which command shows what the chart defaults are, before you change any value?

- [ ] `helm get values ./chart`
- [ ] `helm lint ./chart --values`
- [ ] `helm template ./chart --defaults`
- [x] `helm show values ./chart`

---

`get values` works on a release, `show values` on a chart.
