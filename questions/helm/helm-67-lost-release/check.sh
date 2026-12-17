source /questions/_shared/learn.sh
gone() { [ -z "$(helm list -A --filter '^forgotten$' -q)" ]; }
check "Release forgotten is gone" gone
dp() { deployed hz67 app; }
check "Release app is deployed" dp
