source /questions/_shared/exam.sh
run "The chart is called greeter" 'helm show chart /course/sc104/customize/3/greeter | grep -qx "name: greeter"'
run "Chart version 1.0.0" 'helm show chart /course/sc104/customize/3/greeter | grep -qx "version: 1.0.0"'
run "appVersion 1.27" 'helm show chart /course/sc104/customize/3/greeter | grep -Eqx "appVersion: .?1.27.?"'
run "The original is unchanged" 'helm show chart /course/sc104/customize/3/hello | grep -qx "name: hello"'
