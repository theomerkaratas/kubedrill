source /questions/_shared/learn.sh
check "Size is 512Mi" is drvoe19 pvc/cache '{.spec.resources.requests.storage}' '512Mi'
check "Mode is ReadWriteOnce" is drvoe19 pvc/cache '{.spec.accessModes[0]}' 'ReadWriteOnce'
