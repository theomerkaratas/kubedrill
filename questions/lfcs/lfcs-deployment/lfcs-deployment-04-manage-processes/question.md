# Reprioritize and stop processes

Three processes are running, named `lfcs-spin`, `lfcs-leak` and `lfcs-keep`.

- Give `lfcs-spin` a nice value of `15`
- Stop `lfcs-leak` with the default signal (`SIGTERM`)
- Don't touch `lfcs-keep`

<details>
<summary>Hint</summary>

`pgrep -x lfcs-spin` prints the PID. `ps -o pid,ni,comm -C lfcs-spin` shows the nice value.

</details>

<details>
<summary>Show solution</summary>

```bash
renice -n 15 -p $(pgrep -x lfcs-spin)
pkill -x lfcs-leak
ps -o pid,ni,comm -C lfcs-spin,lfcs-keep
```

</details>
