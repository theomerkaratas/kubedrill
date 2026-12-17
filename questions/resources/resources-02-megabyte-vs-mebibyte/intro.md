`500M` and `500Mi` look almost the same. They are not.

```
500M   = 500 × 1,000 × 1,000 = 500,000,000 bytes
500Mi  = 500 × 1,024 × 1,024 = 524,288,000 bytes
                               -----------
                    difference  24,288,000 bytes  (about 23Mi)
```

The gap grows with the unit:

```
1K vs 1Ki   2.4% apart
1M vs 1Mi   4.9% apart
1G vs 1Gi   7.4% apart
```

So read the task text carefully:

- "500 **megabytes**", "500 MB" → `500M`
- "500 **mebibytes**", "500 MiB" → `500Mi`
- "1 **gigabyte**" → `1G`, "1 **gibibyte**" → `1Gi`

Kubernetes never uses the `B`. It is `M` and `Mi`, not `MB` and `MiB`.

You can do the arithmetic in the shell: `echo $((500 * 1024 * 1024))`
