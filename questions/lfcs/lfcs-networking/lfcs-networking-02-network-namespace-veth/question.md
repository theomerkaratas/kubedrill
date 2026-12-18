# Connect a network namespace with a veth pair

Build this, with the `ip` command:

- A network namespace `lfcs-red`
- A veth pair `veth-host` and `veth-red`. Move `veth-red` into the namespace
- `veth-host` has the address `10.77.0.1/24`, `veth-red` has `10.77.0.2/24`
- Both interfaces are up, and so is `lo` in the namespace

The host must be able to reach `10.77.0.2`.

<details>
<summary>Hint</summary>

`ip link add <a> type veth peer name <b>`, `ip link set <b> netns <ns>`, and `ip netns exec <ns> <command>`.

</details>

<details>
<summary>Show solution</summary>

```bash
ip netns add lfcs-red
ip link add veth-host type veth peer name veth-red
ip link set veth-red netns lfcs-red
ip addr add 10.77.0.1/24 dev veth-host
ip link set veth-host up
ip netns exec lfcs-red ip addr add 10.77.0.2/24 dev veth-red
ip netns exec lfcs-red ip link set veth-red up
ip netns exec lfcs-red ip link set lo up
ip netns exec lfcs-red ip -br addr
```

</details>
