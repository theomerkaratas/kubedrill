source /questions/_shared/exam.sh
soon "Can create Deployments" 'kubectl auth can-i create deployments.apps -n rx-ci --as=system:serviceaccount:rx-ci:pipeline'
run "Cannot read Secrets" '! kubectl auth can-i get secrets -n rx-ci --as=system:serviceaccount:rx-ci:pipeline'
eq "Role deployer exists" rx-ci role/deployer '{.metadata.name}' deployer
