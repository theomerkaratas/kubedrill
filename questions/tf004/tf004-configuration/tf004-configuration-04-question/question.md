What is the difference between `count` and `for_each`?

- [x] `count` uses a number and index, `for_each` uses a map or set and the keys identify the instances
- [ ] `count` is for modules and `for_each` for resources
- [ ] `for_each` only works with numbers
- [ ] They are the same, `count` is the old name

---

Removing an item from the middle of a `count` list shifts the other instances. With `for_each` the keys stay stable.
