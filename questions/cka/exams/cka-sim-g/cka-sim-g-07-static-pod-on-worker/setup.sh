source /questions/_shared/exam.sh
on "$WORKER" 'for f in $(grep -l nginx-guardian /etc/kubernetes/manifests/*.yaml 2>/dev/null); do rm -f "$f"; done
  command -v sshd >/dev/null || { export DEBIAN_FRONTEND=noninteractive; apt-get update -qq && apt-get install -y -qq openssh-server >/dev/null; }
  systemctl enable --now ssh'
on "$CONTROLPLANE" 'export DEBIAN_FRONTEND=noninteractive
  command -v ssh >/dev/null || { apt-get update -qq && apt-get install -y -qq openssh-client >/dev/null; }
  mkdir -p /root/.ssh && chmod 700 /root/.ssh
  test -f /root/.ssh/id_ed25519 || ssh-keygen -q -t ed25519 -N "" -f /root/.ssh/id_ed25519
  grep -qs "^Host worker01" /root/.ssh/config || printf "%s\n" "Host worker01" "  HostName cka-worker" "  User root" "  StrictHostKeyChecking no" "  UserKnownHostsFile /dev/null" "  LogLevel ERROR" >> /root/.ssh/config
  chown root:root /root/.ssh/config && chmod 600 /root/.ssh/config'
key=$(on "$CONTROLPLANE" 'cat /root/.ssh/id_ed25519.pub')
on "$WORKER" "mkdir -p /root/.ssh && chmod 700 /root/.ssh && { grep -qsF '$key' /root/.ssh/authorized_keys || echo '$key' >> /root/.ssh/authorized_keys; } && chmod 600 /root/.ssh/authorized_keys"
on "$CONTROLPLANE" 'ssh -o ConnectTimeout=10 -o BatchMode=yes worker01 true'
