What does the le label of a classic histogram bucket mean?

- [ ] The bucket is the last entry in the list, and it holds all of the other counts
- [ ] The bucket holds the label expression that is used to select its series
- [ ] The number of values that were lost because they did not fit into any bucket
- [x] The bucket counts observations less than or equal to this upper bound

---

Buckets are cumulative: the +Inf bucket equals the total count.
