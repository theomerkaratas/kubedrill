What does `sum without (instance) (x)` do?

- [x] Sums away the instance label and keeps all other labels
- [ ] Sums only the series that have no instance label, and drops the others from the result
- [ ] Keeps only the instance label, and sums the values of all of the other labels away
- [ ] Removes the metric from the result, and returns only the labels of the series

---

`without` lists labels to drop, `by` lists labels to keep.
