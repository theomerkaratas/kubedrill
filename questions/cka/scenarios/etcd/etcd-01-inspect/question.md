# Get to know etcd

You have taken over this cluster and need to document how its etcd is set up. Write the following into files in `/course/etcd1`, one value per file and nothing else:

1. `data-dir.txt`: the data directory of etcd
2. `cert.txt`: the path of the certificate etcd uses to serve clients
3. `image.txt`: the full image of etcd, including the tag

<details>
<summary>Hint 1</summary>

On a kubeadm cluster etcd is a static Pod. Its manifest is in `/etc/kubernetes/manifests`.

</details>

<details>
<summary>Hint 2</summary>

You are looking for `--data-dir`, `--cert-file` (not `--peer-cert-file`) and `image:`.

</details>

<details>
<summary>Show solution</summary>

```bash
M=/etc/kubernetes/manifests/etcd.yaml
grep -E 'data-dir|cert-file|image:' $M

grep -oP -- '--data-dir=\K.*' $M  > /course/etcd1/data-dir.txt
grep -oP -- '- --cert-file=\K.*' $M > /course/etcd1/cert.txt
grep -oP 'image: \K.*' $M > /course/etcd1/image.txt
```

Almost every etcd task in the exam starts here: endpoints, certificates and the data directory are all in this one file.

</details>
