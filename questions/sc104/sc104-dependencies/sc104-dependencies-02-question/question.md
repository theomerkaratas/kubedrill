A dependency has `condition: redis.enabled`. A user sets `--set redis.enabled=false`. What happens?

- [ ] The subchart is installed with no Pods
- [ ] `helm install` fails
- [x] The `redis` subchart isn't rendered or installed
- [ ] The condition is ignored

---

The condition uses a path in the parent's values.
