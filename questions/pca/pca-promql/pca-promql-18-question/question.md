What does `predict_linear(node_filesystem_avail_bytes[6h], 4*3600) < 0` express?

- [x] At the current trend the filesystem will be full within four hours
- [ ] The filesystem has been full for six hours, as the series was below zero then
- [ ] The filesystem was full four hours ago, according to the trend of the last six
- [ ] Six filesystems are full at this moment, and their space is predicted to stay low

---

predict_linear extrapolates a gauge from a range of samples.
