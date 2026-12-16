gone() { local out; out=$(kubectl get nodes -o name) && ! grep -qx node/node01 <<<"$out"; }
check "node01 is no longer part of the cluster" gone
check "kubeadm has been reset on node01" on node01 '! test -e /etc/kubernetes/kubelet.conf'
moved() { gone && [ "$(kubectl -n k8s-maint get deployment report -o jsonpath='{.status.availableReplicas}')" = 3 ]; }
check "All 3 replicas of report are available on other nodes" moved
