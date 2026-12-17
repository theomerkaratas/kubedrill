source /questions/_shared/learn.sh
t() { on "$CONTROLPLANE" '[ "$(kubectl --kubeconfig /course/kc07/config config get-contexts -o name | sort)" = "$(printf "admin\nstaging")" ]'; }
check "Only admin and staging are left" t
