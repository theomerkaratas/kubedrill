source /questions/_shared/learn.sh
check "The subject is a Group" is rb11 rolebinding/devs '{.subjects[0].kind}' 'Group'
check "It is developers" is rb11 rolebinding/devs '{.subjects[0].name}' 'developers'
