# Redirect a port with NAT

Clients use port `8080`, but the application listens on `18080` on this server.

- Redirect incoming TCP traffic to port `8080` to port `18080` (the `PREROUTING` chain of the `nat` table, target `REDIRECT`)
- Do the same for connections that start on this server itself (the `OUTPUT` chain)

<details>
<summary>Hint</summary>

`iptables -t nat -A <chain> -p tcp --dport 8080 -j REDIRECT --to-ports 18080`. In `OUTPUT` limit it to the loopback with `-d 127.0.0.0/8` if you want to be precise.

</details>

<details>
<summary>Show solution</summary>

```bash
iptables -t nat -A PREROUTING -p tcp --dport 8080 -j REDIRECT --to-ports 18080
iptables -t nat -A OUTPUT -p tcp --dport 8080 -j REDIRECT --to-ports 18080
iptables -t nat -S PREROUTING
iptables -t nat -S OUTPUT
```

</details>
