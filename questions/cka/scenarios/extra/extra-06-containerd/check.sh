source /questions/_shared/exam.sh
run "sandbox-image is the configured image" '[ "$(tr -d "[:space:]" < /course/extra-06/sandbox-image)" = "$(grep sandbox_image /etc/containerd/config.toml | sed "s/.*= *\"\(.*\)\"/\1/")" ]'
run "cgroup-driver matches the configuration" 'want=cgroupfs; grep -q "SystemdCgroup = true" /etc/containerd/config.toml && want=systemd; [ "$(tr -d "[:space:]" < /course/extra-06/cgroup-driver)" = "$want" ]'
run "apiserver-id is the running container" '[ "$(tr -d "[:space:]" < /course/extra-06/apiserver-id)" = "$(crictl ps --name kube-apiserver -q | head -n 1)" ]'
