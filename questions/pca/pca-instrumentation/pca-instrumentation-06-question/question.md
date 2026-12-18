Which name follows Prometheus naming conventions for a counter of processed bytes?

- [ ] `IngestProcessedKB`, which names the unit in the style of a class
- [ ] `bytes_processed_ms`, which names the unit and the time in the same name
- [x] `ingest_processed_bytes_total`
- [ ] `ingest.bytes.count`, which separates the parts of the name with dots

---

Use snake_case, base units such as bytes and seconds, and `_total` for counters.
