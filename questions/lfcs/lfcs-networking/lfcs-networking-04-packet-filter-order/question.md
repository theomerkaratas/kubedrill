# Block a network, but let one host through

The service on TCP port `9999` of this server must only be used by one host of the `10.10.10.0/24` network.

In the `INPUT` chain of the `filter` table:

- Drop TCP traffic to port `9999` from `10.10.10.0/24`
- Accept TCP traffic to port `9999` from `10.10.10.5`, and make sure that this rule comes *before* the drop rule

<details>
<summary>Hint</summary>

`iptables -S INPUT` lists the rules in order. Add the drop rule first with `-A`, then the accept rule with `-I INPUT 1`.

</details>

<details>
<summary>Show solution</summary>

```bash
iptables -A INPUT -p tcp -s 10.10.10.0/24 --dport 9999 -j DROP
iptables -I INPUT 1 -p tcp -s 10.10.10.5 --dport 9999 -j ACCEPT
iptables -S INPUT
```

</details>
