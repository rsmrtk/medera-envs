#!/usr/bin/env bash
# Pins application and policy versions by commit SHA. Edits files only; review the diff, then commit and push.
#   promote.sh staging   pins the heads of the staging branches of medera and medera-infra
#   promote.sh prod      copies the pins from staging; every SHA must already be on master
set -euo pipefail
cd "$(dirname "$0")/.."
env=${1:-}
case "$env" in staging | prod) ;; *) echo "usage: promote.sh staging|prod" >&2; exit 2 ;; esac

pin() { # pin <repository> <file>
  local repo=$1 file=$2 sha status
  if [ "$env" = staging ]; then
    sha=$(git ls-remote "https://github.com/rsmrtk/$repo.git" refs/heads/staging | cut -f1)
  else
    sha=$(sed -nE "s#.*rsmrtk/$repo//.*ref=([0-9a-f]{40})\$#\1#p" "staging/$file")
  fi
  [[ "$sha" =~ ^[0-9a-f]{40}$ ]] || { echo "FAIL: no commit SHA for $repo"; exit 1; }
  if [ "$env" = prod ]; then
    status=$(gh api "repos/rsmrtk/$repo/compare/$sha...master" -q .status)
    [[ "$status" = ahead || "$status" = identical ]] || { echo "FAIL: $repo $sha is not on master ($status)"; exit 1; }
  fi
  sed -i.bak -E "s#(rsmrtk/$repo//.*ref=).*#\1$sha#" "$env/$file" && rm -f "$env/$file.bak"
  echo "$env: $repo $sha"
}
pin medera medera/kustomization.yaml
pin medera-infra policies/kustomization.yaml
git --no-pager diff --stat
