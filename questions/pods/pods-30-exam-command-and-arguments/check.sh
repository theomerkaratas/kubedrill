source /questions/_shared/exam.sh
eq "command" ox-args pod/greeter '{.spec.containers[0].command}' '["/bin/echo"]'
eq "args" ox-args pod/greeter '{.spec.containers[0].args}' '["exam","ready"]'
soon "It printed the text" 'kubectl -n ox-args logs greeter | grep -qx "exam ready"'
