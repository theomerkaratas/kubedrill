source /questions/_shared/exam.sh
eq "New image" pods-37 pod/solo '{.spec.containers[0].image}' nginx:1.27-alpine
eq "Same Pod" pods-37 pod/solo '{.metadata.annotations.kubedrill/original}' yes
