#!/bin/sh
# Copies the questions of this image into the volume at /target, unless it already holds
# exactly them. The fingerprint is written last: a copy that was cut short is done again.
set -eu
src=/questions
dst=/target

if [ -f "$dst/.fingerprint" ] && cmp -s /fingerprint "$dst/.fingerprint"; then
  echo "questions: already up to date ($(cat /fingerprint | cut -c1-12))"
  exit 0
fi

rm -f "$dst/.fingerprint"
find "$dst" -mindepth 1 -maxdepth 1 -exec rm -rf {} +
cp -R "$src"/. "$dst"/
cp /fingerprint "$dst/.fingerprint"
echo "questions: copied $(find "$dst" -type f | wc -l) files"
