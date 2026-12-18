source /questions/_shared/exam.sh
eq "completions is 4" ckad-job-parallel job/report '{.spec.completions}' 4
eq "parallelism is 2" ckad-job-parallel job/report '{.spec.parallelism}' 2
eq "backoffLimit is 2" ckad-job-parallel job/report '{.spec.backoffLimit}' 2
eq "Image is busybox:1.36" ckad-job-parallel job/report '{.spec.template.spec.containers[0].image}' busybox:1.36
soon "The Job finished 4 Pods" '[ "$(kubectl -n ckad-job-parallel get job report -o jsonpath="{.status.succeeded}")" = 4 ]'
