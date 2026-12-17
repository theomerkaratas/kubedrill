source /questions/_shared/exam.sh
soon "Can create Deployments in rx-dev" 'kubectl auth can-i create deployments.apps -n rx-dev --as=aylin'
run "Cannot do so in default" '! kubectl auth can-i create deployments.apps -n default --as=aylin'
