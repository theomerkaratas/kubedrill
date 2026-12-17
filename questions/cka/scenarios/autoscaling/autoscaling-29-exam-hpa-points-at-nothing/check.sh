source /questions/_shared/exam.sh
eq "Target is mailer" ux-mail hpa/mailer '{.spec.scaleTargetRef.name}' mailer
