# Follow a Service into iptables

Service `quote` in Namespace `hard-proxy` has two endpoints.

1. Write all iptables rules of this node's `nat` table which mention that Service into `/course/hard/20/rules.txt`
2. Write the two `podIP:port` addresses that traffic for the Service is DNATed to into `/course/hard/20/backends.txt`, one per line

<details>
<summary>Hint</summary>

kube-proxy puts `namespace/service` into the comment of its rules. `iptables-save -t nat`.

</details>

<details>
<summary>Show solution</summary>

```bash
for i in $(seq 30); do [ "$(iptables-save -t nat | grep 'hard-proxy/quote' | grep -c DNAT)" -ge 2 ] && break; sleep 2; done
iptables-save -t nat | grep 'hard-proxy/quote' > /course/hard/20/rules.txt
grep DNAT /course/hard/20/rules.txt | grep -oE -- '--to-destination [0-9.]+:[0-9]+' | cut -d' ' -f2 | sort -u > /course/hard/20/backends.txt
```

</details>
