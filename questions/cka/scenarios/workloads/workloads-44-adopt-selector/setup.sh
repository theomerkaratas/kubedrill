source /questions/_shared/exam.sh
fresh_ns workloads-44
for d in one:blue two:blue three:red; do kubectl -n workloads-44 create deployment ${d%%:*} --image=nginx:1.27-alpine; kubectl -n workloads-44 label deploy ${d%%:*} team=${d##*:}; done
