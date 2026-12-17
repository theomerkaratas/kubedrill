`helm test <release>` runs the release's resources annotated `helm.sh/hook: test`. A test passes when its container exits with code 0. By convention they live in `templates/tests/`.
