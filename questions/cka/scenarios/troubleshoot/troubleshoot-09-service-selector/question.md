# Nobody home

In Namespace `ts-cart` the Deployment `cart` is healthy, but its Service does not answer:

```bash
kubectl -n ts-cart exec client -- wget -qO- -T 3 http://cart
```

Fix the problem. Do not change the Deployment.

<details>
<summary>Hint 1</summary>

Does the Service have any endpoints? `kubectl -n ts-cart get endpoints cart`

</details>

<details>
<summary>Hint 2</summary>

Compare the selector of the Service with `kubectl -n ts-cart get pods --show-labels`.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ts-cart get endpoints cart
kubectl -n ts-cart get pods --show-labels

kubectl -n ts-cart patch service cart -p '{"spec":{"selector":{"app":"cart"}}}'
kubectl -n ts-cart exec client -- wget -qO- -T 3 http://cart
```

Empty endpoints almost always mean one of two things: the selector matches nothing, or the matching Pods are not Ready.

</details>
