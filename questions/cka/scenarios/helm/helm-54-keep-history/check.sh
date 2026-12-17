source /questions/_shared/learn.sh
kept() { [ -n "$(kubectl -n hx54 get secret -l owner=helm,name=app,status=uninstalled -o name)" ]; }
check "The release is recorded as uninstalled" kept
gone() { [ -z "$(kubectl -n hx54 get deployment app-hello --ignore-not-found -o name)" ]; }
check "The Deployment is gone" gone
