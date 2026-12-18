# Find who listens on a port and where the default route goes

- Write the name of the process that listens on TCP port `6443` to `/root/lfcs-listener.txt`
- Write the IPv4 default gateway and its interface, as `<gateway> <interface>` on one line, to `/root/lfcs-gateway.txt`

<details>
<summary>Hint</summary>

`ss -ltnp 'sport = :6443'` and `ip -4 route show default`.

</details>

<details>
<summary>Show solution</summary>

```bash
ss -ltnp 'sport = :6443'
ss -ltnpH 'sport = :6443' | grep -o '"[^"]*"' | awk 'NR==1' | tr -d '"' > /root/lfcs-listener.txt
ip -4 route show default
ip -4 route show default | awk 'NR==1{print $3, $5}' > /root/lfcs-gateway.txt
```

</details>
