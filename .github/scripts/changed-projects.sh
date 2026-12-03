#!/usr/bin/env bash
# Finner prosjektene CI skal kjøre: mapper i roten med en kjørbar ci.sh.
# Med en base-commit tas bare prosjektene med endringer siden den. Uten base, med en base som
# ikke finnes, eller når noe under .github/ er endret, tas alle prosjektene.
# Skriver to JSON-lister, linux=[...] og macos=[...], til $GITHUB_OUTPUT (eller stdout).
# Et prosjekt med filen .ci-macos bygges på Mac.
# Bruk: .github/scripts/changed-projects.sh [BASE_SHA]
set -euo pipefail

base=${1:-}
out=${GITHUB_OUTPUT:-/dev/stdout}

projects=()
for dir in */; do
  dir=${dir%/}
  if [[ -x "$dir/ci.sh" ]]; then projects+=("$dir"); fi
done

run_all=true
changed=""
if [[ -n "$base" && ! "$base" =~ ^0+$ ]] && git cat-file -e "$base^{commit}" 2>/dev/null; then
  changed=$(git diff --name-only "$base" HEAD)
  run_all=false
  if grep -q '^\.github/' <<<"$changed"; then run_all=true; fi
fi

linux=()
macos=()
for p in ${projects[@]+"${projects[@]}"}; do
  if ! $run_all && ! grep -q "^$p/" <<<"$changed"; then continue; fi
  if [[ -f "$p/.ci-macos" ]]; then macos+=("$p"); else linux+=("$p"); fi
done

to_json() { if (($#)); then printf '%s\n' "$@" | jq -R . | jq -cs .; else echo '[]'; fi; }
{
  echo "linux=$(to_json ${linux[@]+"${linux[@]}"})"
  echo "macos=$(to_json ${macos[@]+"${macos[@]}"})"
} >>"$out"
