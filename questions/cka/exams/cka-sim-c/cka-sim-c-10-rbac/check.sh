source /questions/_shared/learn.sh
can() { [ "$(kubectl auth can-i "$1" "$2" -n "${3:-project-seal}" --as=system:serviceaccount:project-seal:scheduler-bot 2>/dev/null)" = yes ]; }
cannot() { kubectl -n project-seal get serviceaccount scheduler-bot >/dev/null && ! can "$@"; }
check "Role scheduler-bot exists" kubectl -n project-seal get role scheduler-bot
check "RoleBinding scheduler-bot exists" kubectl -n project-seal get rolebinding scheduler-bot
check "It can create jobs" can create jobs
check "It can create cronjobs" can create cronjobs
check "It cannot read jobs" cannot get jobs
check "It cannot delete cronjobs" cannot delete cronjobs
check "It cannot create jobs in other Namespaces" cannot create jobs default
