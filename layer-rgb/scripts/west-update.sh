#!/bin/bash
# Anonymous git protocol v2 fetches from GitHub get a 401 inside Docker Desktop;
# protocol v1 works for most projects. Prints the projects that are still missing.
git config --global --add safe.directory '*'
git config --global protocol.version 1
export GIT_TERMINAL_PROMPT=0
cd /workspaces/zmk
[ -d .west ] || west init -l app
west update >/dev/null 2>&1 || true
west list -f "{name} {url} {revision} {path}" 2>/dev/null | while read name url rev path; do
  [ "$name" = "manifest" ] && continue
  if [ ! -d "$path/.git" ] || [ -z "$(ls -A "$path" | grep -v '^\.git$')" ]; then
    echo "MISSING $url $rev $path"
  fi
done
