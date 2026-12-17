source /questions/_shared/learn.sh
check "It binds admin" is drrbc23 rolebinding/carla '{.roleRef.name}' 'admin'
check "It is for carla" is drrbc23 rolebinding/carla '{.subjects[0].name}' 'carla'
