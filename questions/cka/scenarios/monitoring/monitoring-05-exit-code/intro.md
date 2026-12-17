A terminated container leaves an **exit code**, and it narrows things down fast:

```text
0     finished normally
1     the app failed by itself
127   command not found
137   killed (often out of memory)
```

It is in `.status.containerStatuses[].state.terminated.exitCode`.
