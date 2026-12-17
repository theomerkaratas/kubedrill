source /questions/_shared/exam.sh
fresh_ns ox-clean
fresh_dir /course/pods-29
node_sh <<'KUBEDRILL_SETUP'
r() { kubectl -n ox-clean run $1 --image=busybox:1.36 -l $2 --overrides='{"spec":{"terminationGracePeriodSeconds":0}}' -- sleep 1d; }
r t1 env=test
r t2 env=test
r t3 env=test,keep=yes
r p1 env=prod
KUBEDRILL_SETUP
