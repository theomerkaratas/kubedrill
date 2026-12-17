source /questions/_shared/learn.sh
check "It binds view" is drrbc21 rolebinding/ayse '{.roleRef.name}' 'view'
check "It is for ayse" is drrbc21 rolebinding/ayse '{.subjects[0].name}' 'ayse'
