# Helpers for the kubeadm questions: extra machines which are reachable from the
# lab terminal with `ssh <name>`. Source this from a question's setup.sh.

remove_extra_nodes() {
  local id name
  for id in $(docker ps -aq --filter label=cka-lab.extra-node); do
    name=$(docker inspect -f '{{.Name}}' "$id")
    name=${name#/}
    kubectl delete node "$name" --ignore-not-found --wait=false >/dev/null 2>&1 || true
    docker rm -f -v "$id" >/dev/null
  done
}

# new_node NAME: a fresh machine with containerd, kubeadm and kubelet, not part of any cluster.
# There is only ever one: the machine of the previous question is removed first.
new_node() {
  local name=$1 i key
  remove_extra_nodes
  kubectl delete node "$name" --ignore-not-found >/dev/null
  echo "Starting machine $name"
  docker run -d --tty --name "$name" --hostname "$name" \
    --label cka-lab.extra-node=true \
    --label io.x-k8s.kind.cluster=cka --label io.x-k8s.kind.role=worker \
    --privileged --security-opt seccomp=unconfined --security-opt apparmor=unconfined \
    --tmpfs /tmp --tmpfs /run --volume /var --volume /lib/modules:/lib/modules:ro \
    --cgroupns=private --network kind --init=false "$NODE_IMAGE" >/dev/null
  for i in $(seq 30); do
    docker exec "$name" crictl info >/dev/null 2>&1 && break
    sleep 2
  done
  # The Docker VM may have swap enabled, which the kubelet refuses by default
  on "$name" 'echo "KUBELET_EXTRA_ARGS=--fail-swap-on=false" > /etc/default/kubelet'

  echo "Setting up SSH"
  on "$name" 'export DEBIAN_FRONTEND=noninteractive
    apt-get update -qq && apt-get install -y -qq openssh-server >/dev/null && systemctl enable --now ssh'
  on "$CONTROLPLANE" 'export DEBIAN_FRONTEND=noninteractive
    command -v ssh >/dev/null || { apt-get update -qq && apt-get install -y -qq openssh-client >/dev/null; }
    mkdir -p /root/.ssh && chmod 700 /root/.ssh
    test -f /root/.ssh/id_ed25519 || ssh-keygen -q -t ed25519 -N "" -f /root/.ssh/id_ed25519
    grep -qs "cka-lab machines" /root/.ssh/config || printf "%s\n" "# cka-lab machines" "Host node01 kube-new" "  User root" "  StrictHostKeyChecking no" "  UserKnownHostsFile /dev/null" "  LogLevel ERROR" >> /root/.ssh/config
    chown root:root /root/.ssh/config && chmod 600 /root/.ssh/config'
  key=$(on "$CONTROLPLANE" 'cat /root/.ssh/id_ed25519.pub')
  on "$name" "mkdir -p /root/.ssh && chmod 700 /root/.ssh && echo '$key' > /root/.ssh/authorized_keys && chmod 600 /root/.ssh/authorized_keys"
  on "$CONTROLPLANE" "ssh -o ConnectTimeout=10 -o BatchMode=yes $name true" || return 1
  echo "Machine $name is ready: ssh $name"
}
