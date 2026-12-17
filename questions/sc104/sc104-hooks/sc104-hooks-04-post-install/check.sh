source /questions/_shared/exam.sh
run "It is a Job named web-smoke" 'o=$(helm template web /course/sc104/hooks/4/hello -s templates/smoke.yaml) && grep -q "kind: Job" <<<"$o" && grep -q "name: web-smoke" <<<"$o"'
run "It is a post-install hook" 'helm template web /course/sc104/hooks/4/hello -s templates/smoke.yaml | grep -Eq "helm.sh/hook.?: *.?post-install"'
run "It uses busybox:1.36" 'helm template web /course/sc104/hooks/4/hello -s templates/smoke.yaml | grep -q "image: .*busybox:1.36"'
run "It never restarts" 'helm template web /course/sc104/hooks/4/hello -s templates/smoke.yaml | grep -q "restartPolicy: Never"'
