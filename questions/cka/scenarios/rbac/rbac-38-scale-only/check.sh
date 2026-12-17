source /questions/_shared/exam.sh
run "It can scale" 'kubectl auth can-i patch deployments.apps --subresource=scale -n rbac-38 --as=system:serviceaccount:rbac-38:autoscale-bot'
run "It cannot patch Deployments" '! kubectl auth can-i patch deployments.apps -n rbac-38 --as=system:serviceaccount:rbac-38:autoscale-bot'
