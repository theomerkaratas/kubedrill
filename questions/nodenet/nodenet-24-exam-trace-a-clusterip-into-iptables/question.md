# Trace a ClusterIP into iptables

Service `inventory` exists in Namespace `yx-nat`. Save the iptables rules of the **nat** table on the control plane which mention this Service to `/course/nodenet-24/rules`.

<details>
<summary>Hint</summary>

kube-proxy puts `<namespace>/<service>` into the rule comments.

</details>

<details>
<summary>Show solution</summary>

```bash
for i in $(seq 15); do iptables-save -t nat | grep yx-nat/inventory > /course/nodenet-24/rules && break; sleep 3; done
```

</details>
