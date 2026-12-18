You want `helm upgrade` to keep every value you gave in earlier releases and change only one. Which command does it?

- [ ] `helm upgrade web ./chart --set image.tag=2.0`
- [ ] `helm upgrade web ./chart --reset-values --set image.tag=2.0`
- [ ] `helm upgrade web ./chart --keep-values image.tag=2.0`
- [x] `helm upgrade web ./chart --reuse-values --set image.tag=2.0`

---

Without `--reuse-values`, values from earlier releases are not carried over, only the chart defaults and what you pass now.
