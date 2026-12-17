source /questions/_shared/exam.sh
source /questions/_shared/nodes.sh
# Task 3 normally created the machine already.
on kube-new true 2>/dev/null || new_node kube-new
on kube-new 'set -e
  systemctl disable --now cri-shim 2>/dev/null || true
  dpkg -r cri-shim 2>/dev/null || true
  for f in /etc/sysctl.d/*.conf; do [ -f "$f" ] || continue; grep -qE "^ *net.ipv4.ip_forward" "$f" && sed -i -E "/^ *net.ipv4.ip_forward/d" "$f"; done
  d=$(mktemp -d)
  mkdir -p $d/DEBIAN $d/etc/systemd/system
  printf "Package: cri-shim\nVersion: 1.4.0\nArchitecture: all\nMaintainer: kubedrill\nDescription: placeholder runtime shim for a lab task\n" > $d/DEBIAN/control
  printf "[Unit]\nDescription=cri-shim (kubedrill lab)\n\n[Service]\nExecStart=/bin/sleep infinity\n\n[Install]\nWantedBy=multi-user.target\n" > $d/etc/systemd/system/cri-shim.service
  chmod 755 $d $d/DEBIAN
  dpkg-deb --root-owner-group -b $d /root/cri-shim_1.4.0.deb >/dev/null
  rm -rf $d'
