# Highest memory consumer

Find out which Pod in Namespace `mx-top` uses the most **memory** right now and write its name to `/course/monitoring-33/pod`. metrics-server is installed, but may need a minute for its first values.

<details>
<summary>Hint</summary>

`kubectl top pod --sort-by`

</details>

<details>
<summary>Show solution</summary>

```bash
for i in $(seq 18); do p=$(kubectl -n mx-top top pod --no-headers --sort-by=memory 2>/dev/null | awk 'NR==1{print $1}'); [ "$(kubectl -n mx-top top pod --no-headers 2>/dev/null | wc -l)" = 3 ] && break; sleep 10; done
echo $p > /course/monitoring-33/pod
```

</details>
