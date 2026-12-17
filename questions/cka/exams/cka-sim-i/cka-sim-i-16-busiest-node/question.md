# The busiest node of three clusters

The monitoring job saved the output of `kubectl top nodes` from three clusters into `/course/sim-i/16/`, one file per cluster: `aurora.txt`, `basalt.txt` and `cinder.txt`.

Find the node which uses the most CPU (in cores, not in percent) across **all three clusters**, and write it to `/course/sim-i/16/high-cpu-node` in the format `cluster_name,node_name`.

<details>
<summary>Hint</summary>

Values ending in `m` are millicores. Careful: the highest percentage is not necessarily the highest usage.

</details>

<details>
<summary>Show solution</summary>

```bash
d=/course/sim-i/16
for c in aurora basalt cinder; do
  awk -v c=$c 'NR>1 {v=$2; sub(/m$/,"",v); print v+0, c","$1}' $d/$c.txt
done | sort -n | tail -1 | cut -d' ' -f2 > $d/high-cpu-node
```

</details>
