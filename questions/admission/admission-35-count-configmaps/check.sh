source /questions/_shared/exam.sh
eq "3 Secrets" admission-35 quota/secret-cap '{.spec.hard.count/secrets}' 3
