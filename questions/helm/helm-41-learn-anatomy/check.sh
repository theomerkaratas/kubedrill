source /questions/_shared/learn.sh
check "name.txt contains the rendered Deployment name" file_is /course/h41/name.txt demo-hello
check "Release demo is installed in h41" deployed h41 demo
check "Deployment demo-hello exists" kubectl -n h41 get deployment demo-hello
