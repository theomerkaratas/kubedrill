source /questions/_shared/constraint.sh
eq "An ephemeral container inspector is attached" extra-debug pod/ledger '{.spec.ephemeralContainers[*].name}' inspector
eq "It uses busybox:1.36" extra-debug pod/ledger '{.spec.ephemeralContainers[0].image}' busybox:1.36
eq "It targets the container main" extra-debug pod/ledger '{.spec.ephemeralContainers[0].targetContainerName}' main
file_ok() { [ "$(on "$CONTROLPLANE" 'cat /course/extra-04/mode' | tr -d '[:space:]')" = orchid-42 ]; }
check "The file has the value of MODE" file_ok
frozen "The Pod was not restarted or recreated" e04 pod/ledger extra-debug '{.metadata.uid} {.status.containerStatuses[0].restartCount}'
