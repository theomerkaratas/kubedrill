The user runs `helm install web ./chart --set image.tag=1.10`. The chart renders `tag: 1.1`. What fixes it?

- [x] Use `--set-string image.tag=1.10`
- [ ] Use `--set image.tag="1.10"` in the shell
- [ ] Add a trailing space to the value
- [ ] Put `1.10` in `Chart.yaml`

---

The shell removes the quotes, so Helm parses `1.10` as a number. `--set-string` keeps it a string.
