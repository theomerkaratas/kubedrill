# Read the container runtime

On the control plane, collect these facts about the container runtime into `/course/extra-06/`:

- `sandbox-image`: the pause image containerd is configured to use
- `cgroup-driver`: `systemd` or `cgroupfs`, as the runc section of the containerd configuration says
- `apiserver-id`: the id of the running `kube-apiserver` container as listed by `crictl` (the full id)

<details>
<summary>Hint</summary>

The containerd configuration is in `/etc/containerd/config.toml`. `crictl ps --name kube-apiserver -q`.

</details>

<details>
<summary>Show solution</summary>

```bash
mkdir -p /course/extra-06
grep sandbox_image /etc/containerd/config.toml | sed 's/.*= *"\(.*\)"/\1/' > /course/extra-06/sandbox-image
if grep -q 'SystemdCgroup = true' /etc/containerd/config.toml; then echo systemd; else echo cgroupfs; fi > /course/extra-06/cgroup-driver
crictl ps --name kube-apiserver -q > /course/extra-06/apiserver-id
```

</details>
