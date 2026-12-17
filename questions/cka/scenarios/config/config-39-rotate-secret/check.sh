source /questions/_shared/exam.sh
soon "The Pod sees the new password" 'kubectl -n config-39 exec deploy/backend -- env | grep -q "n3w-pass-19"'
