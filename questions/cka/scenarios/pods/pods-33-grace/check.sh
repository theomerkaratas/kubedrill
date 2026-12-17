source /questions/_shared/exam.sh
eq "75 seconds" pods-33 pod/slowpoke '{.spec.terminationGracePeriodSeconds}' 75
