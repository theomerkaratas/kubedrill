source /questions/_shared/learn.sh
check "It binds edit" is drrbc22 rolebinding/boris '{.roleRef.name}' 'edit'
check "It is for boris" is drrbc22 rolebinding/boris '{.subjects[0].name}' 'boris'
