What is the difference between `count` and `for_each`?

- [x] `count` uses a number and an index, `for_each` uses a map or set with keys
- [ ] `count` is only for modules, and `for_each` is only for resources and data
- [ ] `for_each` only works with numbers, and `count` only with strings
- [ ] They are the same, and `count` is just the older name for `for_each`

---

Removing an item from the middle of a `count` list shifts the other instances. With `for_each` the keys stay stable.
