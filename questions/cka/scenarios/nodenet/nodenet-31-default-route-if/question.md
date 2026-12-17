# Which interface leaves the node?

Write the name of the network interface that carries the **default route** of `cka-control-plane` to `/course/nodenet/31/if.txt`.

<details>
<summary>Hint</summary>

`ip route show default`

</details>

<details>
<summary>Show solution</summary>

```bash
ip route show default | awk '{for(i=1;i<NF;i++) if($i=="dev"){print $(i+1); exit}}' > /course/nodenet/31/if.txt
```

</details>
