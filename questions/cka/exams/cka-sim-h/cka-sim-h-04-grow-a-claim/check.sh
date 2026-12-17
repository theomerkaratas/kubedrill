source /questions/_shared/exam.sh
eq "The request is 110Mi" h-mango pvc/mango-claim '{.spec.resources.requests.storage}' 110Mi
eq "It is Bound" h-mango pvc/mango-claim '{.status.phase}' Bound
eq "It is still on h-mango-pv" h-mango pvc/mango-claim '{.spec.volumeName}' h-mango-pv
