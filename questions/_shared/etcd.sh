# Helpers for the etcd questions. Source from setup.sh and check.sh.
#
# Questions which change or break etcd never touch the etcd of the cluster. They use
# "etcd-lab": a separate etcd, run by systemd on the control plane, on port 23790.

cp_run() { on "$CONTROLPLANE" "$*"; }

install_etcd_tools() {
  cp_run 'pid=$(pgrep -xo etcd)
    for bin in etcd etcdctl etcdutl; do
      command -v $bin >/dev/null || install -m 755 /proc/$pid/root/usr/local/bin/$bin /usr/local/bin/$bin
    done'
}

remove_etcd_lab() {
  cp_run 'systemctl stop etcd-lab 2>/dev/null
    systemctl reset-failed etcd-lab 2>/dev/null
    rm -rf /etc/systemd/system/etcd-lab.service /var/lib/etcd-lab* /srv/etcd-lab*
    systemctl daemon-reload'
}

# new_etcd_lab [extra etcd flags]: a fresh, empty, running etcd-lab
new_etcd_lab() {
  install_etcd_tools
  remove_etcd_lab
  put /etc/systemd/system/etcd-lab.service <<EOF
[Unit]
Description=etcd for CKA lab exercises

[Service]
Type=notify
ExecStart=/usr/local/bin/etcd --data-dir=/var/lib/etcd-lab --listen-client-urls=http://127.0.0.1:23790 --advertise-client-urls=http://127.0.0.1:23790 --listen-peer-urls=http://127.0.0.1:23800 --initial-advertise-peer-urls=http://127.0.0.1:23800 --initial-cluster=default=http://127.0.0.1:23800 $*
Restart=on-failure
RestartSec=2
TimeoutStartSec=30

[Install]
WantedBy=multi-user.target
EOF
  cp_run 'systemctl daemon-reload && systemctl start etcd-lab'
}

lab() { cp_run "etcdctl --endpoints=http://127.0.0.1:23790 --command-timeout=5s $*"; }

# For check.sh
running() { cp_run 'systemctl is-active --quiet etcd-lab'; }
key_is() { [ "$(lab get "$1" --print-value-only)" = "$2" ]; }
