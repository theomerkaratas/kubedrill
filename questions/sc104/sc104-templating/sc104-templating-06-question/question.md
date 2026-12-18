A template uses `{{ required "image.repository is required" .Values.image.repository }}`. What happens when the value is empty?

- [x] Rendering fails with that message
- [ ] It renders an empty string
- [ ] It uses the default of the chart
- [ ] It prints a warning

---

`required` is for values with no good default.
