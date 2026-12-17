source /questions/_shared/learn.sh
check "CPU needs no restart" is au08 pod/app '{.spec.containers[0].resizePolicy[?(@.resourceName=="cpu")].restartPolicy}' 'NotRequired'
check "Memory restarts the container" is au08 pod/app '{.spec.containers[0].resizePolicy[?(@.resourceName=="memory")].restartPolicy}' 'RestartContainer'
