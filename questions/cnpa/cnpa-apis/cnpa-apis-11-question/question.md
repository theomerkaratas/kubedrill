Why validate a CRD with an OpenAPI schema?

- [ ] It removes the need for RBAC, since the schema also limits who can write
- [x] Invalid objects are rejected by the API server before a controller sees them
- [ ] It encrypts the objects, so that only the controller can read their fields
- [ ] It makes Pods start faster, because the API server caches the validated objects

---

Users get the error at apply time.
