A Deployment restarts a container that exits. For work that is supposed to **end**, use a **Job**.

```text
completions: 3     it is done after 3 successful Pods
parallelism: 1     how many may run at the same time
backoffLimit: 4    give up after this many failures
```
