# Add a static route

A router is reachable at `10.88.0.2`, through the interface `lfcs-a`. The network `10.99.0.0/24` is behind it.

- Add a route to `10.99.0.0/24` through the gateway `10.88.0.2`
- Write the name of the interface that the kernel uses to reach `10.99.0.5` to `/root/lfcs-route-dev.txt`

<details>
<summary>Hint</summary>

`ip route add <network> via <gateway>`, and `ip route get 10.99.0.5`.

</details>

<details>
<summary>Show solution</summary>

```bash
ip route add 10.99.0.0/24 via 10.88.0.2
ip route get 10.99.0.5
ip route get 10.99.0.5 | grep -o 'dev [^ ]*' | cut -d' ' -f2 > /root/lfcs-route-dev.txt
```

</details>
