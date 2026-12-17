source /questions/_shared/exam.sh
eq "Runs as offline" rx-batch pod/cruncher '{.spec.serviceAccountName}' offline
soon "No token in the container" 'kubectl -n rx-batch exec cruncher -- test ! -e /var/run/secrets/kubernetes.io/serviceaccount/token'
