What is `keep_firing_for` in an alerting rule for?

- [ ] Deleting the alert after a day
- [ ] Repeating the Slack message every second
- [ ] Delaying the first firing
- [x] Keeping the alert firing for a while after its expression stops being true, to reduce flapping

---

`for` delays the start, `keep_firing_for` delays the end.
