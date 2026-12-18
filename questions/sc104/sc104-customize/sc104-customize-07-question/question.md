The chart `web` has a subchart called `redis`. Which line in the parent's values file changes the subchart's `auth.enabled`?

- [ ] Put `redis.enabled: false` under an `auth:` key
- [ ] `global.redis.auth.enabled: false` in the subchart
- [x] Put `auth.enabled: false` under a `redis:` key
- [ ] `web.redis.auth.enabled: false`

---

A subchart's values are nested under its name in the parent.
