# Helpers for the kubeadm questions: extra machines which are reachable from the
# lab terminal with `ssh <name>`. Source this from a question's setup.sh.

# remove_extra_nodes [LABEL]: removes the machines with that label, by default the shared one.
remove_extra_nodes() {
  local id name
  for id in $(docker ps -aq --filter "label=${1:-cka-lab.extra-node}"); do
    name=$(docker inspect -f '{{.Name}}' "$id")
    name=${name#/}
    kubectl delete node "$name" --ignore-not-found --wait=false >/dev/null 2>&1 || true
    docker rm -f -v "$id" >/dev/null
  done
}

# new_node NAME: a fresh machine with containerd, kubeadm and kubelet, not part of any cluster.
# There is only ever one: the machine of the previous question is removed first.
new_node() {
  remove_extra_nodes
  kubectl delete node "$1" --ignore-not-found >/dev/null
  start_machine "$1" cka-lab.extra-node
}

# start_machine NAME LABEL: the machine itself, reachable with `ssh NAME`.
start_machine() {
  local name=$1 label=$2 i key
  echo "Starting machine $name"
  docker run -d --tty --name "$name" --hostname "$name" \
    --label "$label=true" \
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
    grep -qxF "Host '"$name"'" /root/.ssh/config || case '"$name"' in node01|kube-new) ;; *)
      printf "%s\n" "Host '"$name"'" "  User root" "  StrictHostKeyChecking no" "  UserKnownHostsFile /dev/null" "  LogLevel ERROR" >> /root/.ssh/config ;; esac
    chown root:root /root/.ssh/config && chmod 600 /root/.ssh/config'
  key=$(on "$CONTROLPLANE" 'cat /root/.ssh/id_ed25519.pub')
  on "$name" "mkdir -p /root/.ssh && chmod 700 /root/.ssh && echo '$key' > /root/.ssh/authorized_keys && chmod 600 /root/.ssh/authorized_keys"
  on "$CONTROLPLANE" "ssh -o ConnectTimeout=10 -o BatchMode=yes $name true" || return 1
  echo "Machine $name is ready: ssh $name"
}

# new_cluster NAME [WORKER]: a working cluster of its own for one exam question, with
# `kubectl` ready for root on NAME and, if given, a second machine joined as its worker.
# Questions which break a control plane use this, so that the other questions of the exam
# keep a healthy cluster. Its machines are left alone by new_node; there is one such
# cluster at a time.
new_cluster() {
  local name=$1 worker=${2:-} m subnet=210 join
  remove_extra_nodes cka-lab.own-cluster
  for m in $name $worker; do
    start_machine "$m" cka-lab.own-cluster
    on "$m" 'mkdir -p /etc/cni/net.d
      cat > /etc/cni/net.d/10-lab.conflist <<JSON
{"cniVersion":"0.4.0","name":"lab","plugins":[{"type":"ptp","ipMasq":true,"ipam":{"type":"host-local","ranges":[[{"subnet":"10.'$subnet'.0.0/24"}]],"routes":[{"dst":"0.0.0.0/0"}]}}]}
JSON'
    subnet=$((subnet + 1))
  done
  echo "Initializing a cluster on $name"
  on "$name" 'set -e
    kubeadm init --kubernetes-version "$(kubeadm version -o short)" --pod-network-cidr 10.208.0.0/12 --ignore-preflight-errors=all >/var/log/kubeadm-init.log 2>&1 || { tail -30 /var/log/kubeadm-init.log; exit 1; }
    mkdir -p /root/.kube && cp /etc/kubernetes/admin.conf /root/.kube/config
    export KUBECONFIG=/root/.kube/config
    kubectl wait --for=condition=Ready node --all --timeout=180s
    for i in $(seq 60); do kubectl get serviceaccount default >/dev/null 2>&1 && exit 0; sleep 2; done
    exit 1'
  if [ -n "$worker" ]; then
    echo "Joining $worker"
    join=$(on "$name" 'kubeadm token create --print-join-command')
    on "$worker" "$join --ignore-preflight-errors=all >/var/log/kubeadm-join.log 2>&1" || { on "$worker" 'tail -30 /var/log/kubeadm-join.log'; return 1; }
    on "$name" "kubectl wait --for=condition=Ready node/$worker --timeout=180s"
  fi
}
