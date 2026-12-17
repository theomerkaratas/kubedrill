source /questions/_shared/learn.sh
check "It binds edit" is drrbc25 rolebinding/elif '{.roleRef.name}' 'edit'
check "It is for elif" is drrbc25 rolebinding/elif '{.subjects[0].name}' 'elif'
