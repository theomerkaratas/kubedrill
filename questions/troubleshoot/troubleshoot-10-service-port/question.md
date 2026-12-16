# Connection refused

In Namespace `ts-auth` the Service `login` has endpoints and its Pods are Ready, but every request fails:

```bash
kubectl -n ts-auth exec client -- wget -qO- -T 3 http://login
```

The Pods run a default nginx. Fix the problem.

<details>
<summary>Hint 1</summary>

Look at the port in `kubectl -n ts-auth get endpoints login`.

</details>

<details>
<summary>Hint 2</summary>

`port` is where the Service listens, `targetPort` is where the container listens.

</details>

<details>
<summary>Show solution</summary>

```bash
kubectl -n ts-auth get endpoints login

kubectl -n ts-auth patch service login --type=json -p '[{"op":"replace","path":"/spec/ports/0/targetPort","value":80}]'
sleep 3
kubectl -n ts-auth exec client -- wget -qO- -T 3 http://login
```

Kubernetes does not check whether anything listens on the `targetPort`. It will happily create endpoints for a closed port.

</details>
