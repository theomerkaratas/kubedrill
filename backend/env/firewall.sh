#!/usr/bin/env bash
# Keeps what runs in the lab (the terminal is a root shell on a node) away from the
# machine around it. Runs before dockerd starts, and fails closed: if the rules can't be
# set, the container doesn't start.
#
#   FORWARD (traffic leaving the nested containers): public addresses are reachable,
#   because scenarios install packages and pull charts. Private and link-local addresses
#   are not: this machine's network, the other compose services, cloud metadata.
#   INPUT (nested containers talking to this container): the API port is closed. Only
#   nginx may call it, after it has checked the session.
set -euo pipefail

PRIVATE="10.0.0.0/8 172.16.0.0/12 192.168.0.0/16 169.254.0.0/16 100.64.0.0/10"
API_PORT=8000

# The interface this container reaches the outside through. Nested bridges are anything else.
OUT=$(ip -4 route show default | awk '{print $5; exit}')
[ -n "$OUT" ] || { echo "firewall: no default route" >&2; exit 1; }

# Docker adopts this chain when it starts, and keeps it ahead of its own rules.
iptables -N DOCKER-USER 2>/dev/null || true
iptables -F DOCKER-USER

# Containers on the default bridge have no embedded DNS: they use this container's resolvers.
for ns in $(awk '$1 == "nameserver" {print $2}' /etc/resolv.conf | grep -E '^[0-9.]+$' || true); do
  iptables -A DOCKER-USER -o "$OUT" -d "$ns" -p udp --dport 53 -j RETURN
  iptables -A DOCKER-USER -o "$OUT" -d "$ns" -p tcp --dport 53 -j RETURN
done
for net in $PRIVATE; do
  iptables -A DOCKER-USER -o "$OUT" -d "$net" -j REJECT --reject-with icmp-net-prohibited
done
iptables -A DOCKER-USER -j RETURN

# Nothing nested has a reason to open a connection to a port of this container.
iptables -N LAB-INPUT 2>/dev/null || true
iptables -F LAB-INPUT
iptables -A LAB-INPUT -i lo -j RETURN
iptables -A LAB-INPUT -i "$OUT" -j RETURN
iptables -A LAB-INPUT -p tcp --dport "$API_PORT" -j REJECT --reject-with tcp-reset
iptables -A LAB-INPUT -j RETURN
iptables -C INPUT -j LAB-INPUT 2>/dev/null || iptables -I INPUT -j LAB-INPUT

echo "firewall: nested containers reach public addresses only (via $OUT)"
