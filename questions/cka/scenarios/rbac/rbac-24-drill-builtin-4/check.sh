source /questions/_shared/learn.sh
check "It binds view" is drrbc24 rolebinding/deniz '{.roleRef.name}' 'view'
check "It is for deniz" is drrbc24 rolebinding/deniz '{.subjects[0].name}' 'deniz'
