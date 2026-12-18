What happens to a counter when the process restarts?

- [ ] It becomes negative, since the old value is subtracted from the new one
- [ ] It continues from the old value automatically, because the server remembers it
- [ ] It turns into a gauge, since its value is no longer increasing
- [x] It starts again from zero, and functions like rate detect the reset

---

This is why you query counters with rate or increase.
