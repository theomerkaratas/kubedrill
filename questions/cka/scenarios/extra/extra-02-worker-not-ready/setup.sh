source /questions/_shared/constraint.sh
source /questions/_shared/nodes.sh
# The worker can be reached with ssh from the control plane
on "$WORKER" 'export DEBIAN_FRONTEND=noninteractive
  command -v sshd >/dev/null || { apt-get update -qq && apt-get install -y -qq openssh-server >/dev/null; }
  systemctl enable --now ssh >/dev/null 2>&1'
on "$CONTROLPLANE" 'export DEBIAN_FRONTEND=noninteractive
  command -v ssh >/dev/null || { apt-get update -qq && apt-get install -y -qq openssh-client >/dev/null; }
  mkdir -p /root/.ssh && chmod 700 /root/.ssh
  test -f /root/.ssh/id_ed25519 || ssh-keygen -q -t ed25519 -N "" -f /root/.ssh/id_ed25519
  grep -qs "Host cka-worker" /root/.ssh/config || printf "%s\n" "Host cka-worker" "  User root" "  StrictHostKeyChecking no" "  UserKnownHostsFile /dev/null" "  LogLevel ERROR" >> /root/.ssh/config
  chmod 600 /root/.ssh/config'
key=$(on "$CONTROLPLANE" 'cat /root/.ssh/id_ed25519.pub')
on "$WORKER" "mkdir -p /root/.ssh && chmod 700 /root/.ssh && echo '$key' > /root/.ssh/authorized_keys && chmod 600 /root/.ssh/authorized_keys"
on "$CONTROLPLANE" 'ssh -o ConnectTimeout=10 -o BatchMode=yes cka-worker true'
freeze n02 node/cka-worker default '{.metadata.uid}'
# Two faults
on "$WORKER" 'cp /var/lib/kubelet/config.yaml /var/lib/kubelet/config.yaml.orig
  sed -i "s#/etc/kubernetes/pki/ca.crt#/etc/kubernetes/pki/ca.crtt#" /var/lib/kubelet/config.yaml
  grep -q "^cgroupDriver:" /var/lib/kubelet/config.yaml && sed -i "s#^cgroupDriver:.*#cgroupDriver: cgroupfs#" /var/lib/kubelet/config.yaml
  systemctl restart kubelet || true'
for i in $(seq 40); do
  [ "$(kubectl get node cka-worker -o jsonpath='{.status.conditions[?(@.type=="Ready")].status}')" != True ] && exit 0
  sleep 3
done
echo "the node did not become NotReady"; exit 1
