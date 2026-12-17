source /questions/_shared/exam.sh
eq "hostPort" yx-port pod/status '{.spec.containers[0].ports[0].hostPort}' 18088
