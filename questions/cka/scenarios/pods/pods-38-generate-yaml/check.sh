source /questions/_shared/exam.sh
run "The manifest is for draft" 'grep -q "name: draft" /course/pods/38/draft.yaml && grep -q "redis:7-alpine" /course/pods/38/draft.yaml'
gone "No Pod was created" pods-38 pod/draft
