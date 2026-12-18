What is the main idea of native histograms?

- [ ] Histograms that only count errors, and have a bucket for each of the status codes
- [x] Histograms with dynamically chosen, exponentially spaced buckets stored in a single series
- [ ] Histograms that are stored on the client, and sent to the server when they are full
- [ ] Histograms without a _count series, since the count is the sum of all of the buckets

---

They give high resolution at lower cost than many le series, and the buckets can be aggregated.
