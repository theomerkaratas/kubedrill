source /questions/_shared/exam.sh
run "It runs before an install" 'helm template web /course/sc104/hooks/5/hello -s templates/migrate.yaml | grep -E "helm.sh/hook.?:" | grep -q pre-install'
run "It runs before an upgrade" 'helm template web /course/sc104/hooks/5/hello -s templates/migrate.yaml | grep -E "helm.sh/hook.?:" | grep -q pre-upgrade'
run "The previous Job is deleted first" 'helm template web /course/sc104/hooks/5/hello -s templates/migrate.yaml | grep "hook-delete-policy" | grep -q before-hook-creation'
