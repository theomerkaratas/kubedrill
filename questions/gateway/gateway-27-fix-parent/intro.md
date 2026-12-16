When a route does nothing, read it from top to bottom and verify each reference:

```text
1. parentRefs   does that Gateway exist?
2. hostnames    is that the host people actually use?
3. backendRefs  does that Service exist, on that port?
```
