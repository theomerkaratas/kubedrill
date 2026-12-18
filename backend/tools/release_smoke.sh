#!/usr/bin/env bash
# Proves that what a release would publish works: builds the five images from this checkout,
# starts docker-compose.yml with them in a throwaway project, and exercises the lab.
#
#   1. env reports ready (the kind cluster came up),
#   2. a scenario's setup runs through env:8000 and its check, through checker:8000, fails
#      before the task is done and passes after it,
#   3. the egress rules hold: from a nested container a public address is reachable, while a
#      private address, the cloud metadata address and the API port of env are refused.
#
# Run from the repository root:  bash backend/tools/release_smoke.sh
#
# The stack (see lab_stack.sh) is configured by SMOKE_PROJECT, SMOKE_PORT, SMOKE_NODE_TAR, SMOKE_KEEP.
set -euo pipefail

cd "$(dirname "$0")/../.."

SCENARIO=etcd-01-inspect

. backend/tools/lab_stack.sh
stack_start

say "Scenario $SCENARIO: setup"
out=$(call "http://env:8000/api/env/prepare/$SCENARIO") || fail "prepare request failed"
[ "$(printf %s "$out" | json 'd["ok"]')" = True ] || fail "setup did not succeed: $out"

say "Scenario $SCENARIO: unsolved must fail"
out=$(call "http://checker:8000/api/check/$SCENARIO") || fail "check request failed"
printf %s "$out" | json '"passed=%s checks=%d" % (d["passed"], len(d["checks"]))'
[ "$(printf %s "$out" | json '"error" in d')" = False ] || fail "the check errored instead of failing: $out"
[ "$(printf %s "$out" | json 'd["passed"] is False and len(d["checks"]) == 3')" = True ] \
  || fail "the unsolved scenario should fail all 3 checks: $out"

say "Scenario $SCENARIO: solved must pass"
node() { dc exec -T env docker exec cka-control-plane "$@"; }
image=$(node kubectl --kubeconfig=/etc/kubernetes/admin.conf -n kube-system get pod etcd-cka-control-plane \
  -o jsonpath='{.spec.containers[0].image}')
node sh -c "echo /var/lib/etcd > /course/etcd1/data-dir.txt
            echo /etc/kubernetes/pki/etcd/server.crt > /course/etcd1/cert.txt
            echo '$image' > /course/etcd1/image.txt"
out=$(call "http://checker:8000/api/check/$SCENARIO") || fail "check request failed"
[ "$(printf %s "$out" | json 'd["passed"] is True')" = True ] || fail "the solved scenario should pass: $out"
echo "passed"

say "Egress from a nested container"
# A container started by the lab's own Docker, on its default bridge, as a scenario's would be.
nested() { dc exec -T env docker run --rm --network bridge --entrypoint curl "$NODE_IMAGE" -sS -m 10 -o /dev/null "$@"; }
# A public address answers from a nested container. One address being slow or down on a runner
# is not a broken lab, so it takes any of a few, with a few tries; the last error is shown.
expect_reachable() {
  local what=$1 url err=""
  shift
  for attempt in 1 2 3; do
    for url in "$@"; do
      if err=$(nested "$url" 2>&1); then echo "reachable, as it should be: $what ($url)"; return; fi
    done
    sleep 3
  done
  fail "$what ($*) should be reachable from a nested container: $err"
}
expect_refused() {
  code=0; nested "$2" >/dev/null 2>&1 || code=$?
  [ "$code" = 7 ] || fail "$1 ($2) should be refused (curl exit 7), curl exited with $code"
  echo "refused, as it should be: $1"
}
frontend_ip=$(dc exec -T env getent hosts frontend | awk '{print $1; exit}')
gateway=$(dc exec -T env docker network inspect bridge -f '{{(index .IPAM.Config 0).Gateway}}' | tr -d '\r')
[ -n "$frontend_ip" ] && [ -n "$gateway" ] || fail "could not find the frontend ($frontend_ip) or the bridge gateway ($gateway)"

expect_reachable "a public address"                  http://1.1.1.1 http://8.8.8.8 http://9.9.9.9
expect_refused   "another service of the lab"        "http://$frontend_ip/"
expect_refused   "a private address"                 http://10.255.255.1/
expect_refused   "a private address"                 http://192.168.255.1/
expect_refused   "the cloud metadata address"        http://169.254.169.254/
expect_refused   "env:8000 via the bridge gateway"   "http://$gateway:8000/api/env/status"

say "The release works"
