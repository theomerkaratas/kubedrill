A subchart's template uses `.Values.replicas`. The parent sets `child.replicas: 4`. Which value does the subchart see?

- [ ] `.Values.child.replicas` is 4
- [ ] `.Values.replicas` is empty
- [x] `.Values.replicas` is 4
- [ ] `.Values.global.replicas` is 4

---

For the subchart, its own section becomes the top level.
