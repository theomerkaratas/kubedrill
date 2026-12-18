# Make an application reachable on another port

Clients use port `8080`, but the application listens on `18080` on this server.

- Make TCP port `8080` reach the application on `18080`, for traffic that arrives from other hosts
- Do the same for connections that start on this server itself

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
