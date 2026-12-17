source /questions/_shared/exam.sh
check "The failing image was recorded" file_is /course/sim-e/1/bad-image nginx:1.27-alpine-hotfix9
eq "The Deployment runs the working image" e-search deploy/search '{.spec.template.spec.containers[0].image}' nginx:1.27-alpine
up "The rollout is complete" e-search deploy/search
