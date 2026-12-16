# deployed does not mean working

Release `news` in Namespace `h48` was just installed. Users say the site is down.

1. Ask Helm how the release is doing. Write the status it reports into `/course/h48/status.txt`
2. Ask Kubernetes how the Pods are doing, and find the cause
3. Fix it **through Helm** (the image tag should be `1.27-alpine`), and make Helm wait until the Pods are ready

The chart is in `/course/h48/chart`.

<details>
<summary>Hint 1</summary>

`helm status news -n h48`, then `kubectl -n h48 get pods` and `helm get values news -n h48`

</details>

<details>
<summary>Hint 2</summary>

`helm upgrade ... --set image.tag=1.27-alpine --wait --timeout 120s`

</details>

<details>
<summary>Show solution</summary>

```bash
helm status news -n h48
echo deployed > /course/h48/status.txt

kubectl -n h48 get pods
helm get values news -n h48

helm upgrade news /course/h48/chart -n h48 --set image.tag=1.27-alpine --wait --timeout 180s
kubectl -n h48 get pods
```

Helm said `deployed` the whole time, while the Pod was in `ImagePullBackOff` because of a tag that doesn't exist. With `--wait`, the command only returns successfully once the Pod is Ready.

</details>
