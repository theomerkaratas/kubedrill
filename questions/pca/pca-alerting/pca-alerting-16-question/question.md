What is `keep_firing_for` in an alerting rule for?

- [ ] Deleting the alert after a day, even when its expression is still true
- [ ] Repeating the Slack message every second, until a person acknowledges it
- [ ] Delaying the first firing of the alert until the expression has held for a while
- [x] Keeping the alert firing for a while after its expression stops being true, to reduce flapping

---

`for` delays the start, `keep_firing_for` delays the end.
