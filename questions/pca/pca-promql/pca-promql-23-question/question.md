What does the operator `unless` do between two instant vectors?

- [ ] Returns the elements that are present on both sides, with the values of the left
- [ ] Divides the left by the right side, and returns an empty result if one side is missing
- [ ] Returns the elements of the right side that have no match on the left
- [x] Returns the elements of the left side that have no matching element on the right side

---

Example: `up == 0 unless on(instance) maintenance == 1` ignores instances under maintenance.
