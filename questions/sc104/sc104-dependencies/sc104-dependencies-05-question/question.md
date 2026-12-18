What does `Chart.lock` guarantee?

- [ ] The chart can't be changed after it has been packaged
- [ ] The chart is signed by the maintainers of its repository
- [ ] The dependencies are installed in the order of the file
- [x] The same exact versions are used whenever the chart is rebuilt

---

Run `helm dependency build` to use it.
