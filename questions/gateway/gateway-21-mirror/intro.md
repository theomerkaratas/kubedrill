`RequestMirror` sends a **copy** of each request somewhere else and throws the answer away:

```text
request ──▶ app        (client gets this answer)
        └─▶ app-next   (answer is discarded)
```
