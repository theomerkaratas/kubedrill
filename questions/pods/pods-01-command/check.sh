source /questions/_shared/learn.sh
check "command is sleep 4800" is pd01 pod/app '{.spec.containers[0].command}' '["sleep","4800"]'
