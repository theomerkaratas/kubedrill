# Everything but that one

Pods in this cluster get their IPs from `10.244.0.0/16`. One address in that range is sensitive. You can find it in `/course/np8/protected-ip`.

Create a NetworkPolicy named `crawler-egress` in Namespace `np-scan` so that Pods labelled `app=crawler`:

1. Can connect to `10.244.0.0/16` on TCP port `80`
2. **Cannot** connect to the address from `/course/np8/protected-ip`

Use a single `ipBlock`. Other Pods must not be restricted. DNS is not needed for this task.

<details>
<summary>Hint 1</summary>

`ipBlock` has two fields: `cidr` and `except`.

</details>

<details>
<summary>Hint 2</summary>

`except` takes CIDRs, so a single address is written as `<ip>/32`.

</details>

<details>
<summary>Show solution</summary>

```bash
IP=$(cat /course/np8/protected-ip)
kubectl apply -f - <<EOF
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: crawler-egress
  namespace: np-scan
spec:
  podSelector:
    matchLabels:
      app: crawler
  policyTypes: [Egress]
  egress:
    - to:
        - ipBlock:
            cidr: 10.244.0.0/16
            except:
              - $IP/32
      ports:
        - protocol: TCP
          port: 80
EOF
```

Pod IPs change when Pods are recreated, so `ipBlock` is mostly used for addresses outside the cluster. Between Pods, prefer selectors.

</details>
