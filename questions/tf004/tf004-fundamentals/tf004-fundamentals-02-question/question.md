What does the version constraint `~> 5.0` allow?

- [x] Any 5.x version from 5.0 on, but not 6.0
- [ ] Only 5.0 exactly
- [ ] Any version from 5.0 on, including 6.x
- [ ] Only versions below 5.0

---

The pessimistic operator allows the right-most number to grow: `~> 5.0` means `>= 5.0, < 6.0`.
