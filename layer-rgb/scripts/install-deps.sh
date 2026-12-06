#!/bin/bash
set -e
cd /deps
for d in $(find . -name .git -type d -prune | sed 's#/\.git$##'); do
  rm -rf "/workspaces/zmk/$d"
  mkdir -p "/workspaces/zmk/$(dirname "$d")"
  cp -a "$d" "/workspaces/zmk/$d"
  echo "installed ${d#./}"
done
