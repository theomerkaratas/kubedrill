# What Helm thinks vs. what is running

Release `api` in Namespace `h49` was installed with Helm. Last night somebody changed its image with `kubectl`, and didn't tell anyone.

1. Find the image **Helm believes** is running. Write it (like `nginx:1.2.3`) into `/course/h49/helm.txt`
2. Find the image that is **really** configured in the cluster. Write it into `/course/h49/live.txt`

Don't fix anything, only look.

<details>
<summary>Hint 1</summary>

One answer comes from `helm get manifest`, the other from `kubectl get deployment`.

</details>

<details>
<summary>Hint 2</summary>

`helm get manifest api -n h49 | grep image:` and `kubectl -n h49 get deploy api-hello -o jsonpath='{.spec.template.spec.containers[0].image}'`

</details>

<details>
<summary>Show solution</summary>

```bash
helm get manifest api -n h49 | grep image:
kubectl -n h49 get deploy api-hello -o jsonpath='{.spec.template.spec.containers[0].image}{"\n"}'

echo nginx:1.27-alpine > /course/h49/helm.txt
echo nginx:1.25-alpine > /course/h49/live.txt
```

Helm still shows `1.27-alpine`, because that is what it applied. The cluster runs `1.25-alpine`, because that is what your colleague set. Neither command is lying; they answer different questions.

</details>
