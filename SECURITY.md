# Security policy

## Supported versions

Only the latest release is supported. Fixes land on `main` and ship as a new lab version (and, for
questions, a new `kubedrill-questions` pack); older versions are not patched. The current version is
in [VERSION](VERSION).

## Reporting a vulnerability

Please report it privately, not in a public issue or pull request:

1. Open the repository's **Security** tab on GitHub and choose **Report a vulnerability**
   (<https://github.com/theomerkaratas/kubedrill/security/advisories/new>).
2. Say which version you ran, what you did, and what happened. A short reproduction helps.

GitHub private vulnerability reporting is the only channel for now. If that changes, this file will
say so.

## Threat model

KubeDrill is a local practice tool. It is not built to be exposed to a network or shared between
people. Report what breaks the limits below; the items listed as accepted are by design.

**Local use only.** The web port is published on `127.0.0.1` in `docker-compose.yml` and
`install/docker-compose.yml`. Keep it there. Do not put the lab behind a public address or a proxy
for people you do not trust.

**The terminal is a root shell on a node.** The lab terminal is root on a node of a Kubernetes
cluster running inside Docker-in-Docker, and scenario scripts (`setup.sh`, `check.sh`) run as root
too. This is intended: scenarios break nodes, `kube-system` and the kubelet. A question pack is
therefore only ever taken from the project's own registry, by the tag set in the compose file.

**`env` is unprivileged, but not harmless.** The `env` container is not `privileged`, so it does not
see the host's devices. It does hold `SYS_ADMIN`, `NET_ADMIN`, `SYS_RESOURCE` and `SYS_PTRACE`, and
runs with `seccomp=unconfined` and `apparmor=unconfined` (plus writable cgroups and an unconfined
`/proc/sys`), because dockerd, runc and the kubelet need them. Those are broad rights, and what
isolates the lab from your host is the container boundary, which these settings weaken. A flaw in
Docker or the kernel could make an escape from a root shell in `env` easier than from a default
container. Do not run the lab on a machine where that matters.

**Egress is filtered.** `env` sits on its own network with only the web frontend, so it cannot reach
the database, the accounts service or the checker. [firewall.sh](backend/env/firewall.sh) lets the
lab reach public addresses (scenarios install packages and charts) but not private or link-local
ones: not your LAN, the other services or cloud metadata, and not the env API. The container does
not start if the rules cannot be set. A way around these rules is in scope.

**Sign-in is rate limited.** `/api/auth/signin` and `/api/auth/signup` answer 429 with a
`Retry-After` header after 30 requests per client address per minute, and sign-in after 10 attempts
per email that did not succeed in 15 minutes (known and unknown emails alike). A refused request does
not run scrypt. The counters are in the auth service's memory and reset when it restarts. The
address comes from `X-Real-IP`, which nginx sets and the auth service believes only from the
`frontend` container (`TRUSTED_PROXY`). With the port published on `127.0.0.1`, Docker Desktop shows
every client with the gateway's address, so the per-address limit is weak locally; the per-email
limit is the one that counts. It also means someone who can reach the page can lock an email out for
15 minutes by failing 10 times. Each limiter tracks at most 100,000 keys. If that many are live at
once (it takes at least 223 client addresses at the per-address limit, within 15 minutes), emails not
yet tracked are let through unlimited until older keys expire. That favours availability over
locking everybody out; a determined distributed guesser can use it against one account.

**One lab, one user.** Sign-in only decides who may use the page; the env service does not know who
calls it. Leases, setups, the terminal, `reset` and the check all act on one shared cluster, so two
people using one lab at the same time can wipe out each other's scenario. The terminal limit is a
ceiling on `docker exec` processes, not a per-user quota. Run one lab per person. Not being
multi-user is a known limit, not a vulnerability.
