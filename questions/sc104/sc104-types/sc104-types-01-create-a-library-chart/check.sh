source /questions/_shared/exam.sh
run "common is a library chart" 'helm show chart /course/sc104/types/1/common | grep -qx "type: library"'
run "Version 0.1.0" 'helm show chart /course/sc104/types/1/common | grep -qx "version: 0.1.0"'
run "common.labels is defined and outputs team: platform" 'grep -rq "define \"common.labels\"" /course/sc104/types/1/common/templates && grep -rq "team: platform" /course/sc104/types/1/common/templates'
run "The chart lints" 'helm lint /course/sc104/types/1/common'
