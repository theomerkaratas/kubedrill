source /questions/_shared/exam.sh
eq "It is immutable" config-41 configmap/release-info '{.immutable}' true
