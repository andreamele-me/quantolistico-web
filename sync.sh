#!/usr/bin/env bash
# Sincronizza il ramo in cui ti trovi con lo stesso ramo su origin.
# Non pubblica nulla da solo: pubblicare il sito = mettere su `main` (vedi SYNC.md).
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT"

cmd="${1:-}"
msg="${2:-}"

branch="$(git branch --show-current)"
if [[ -z "$branch" ]]; then
  echo "Nessun ramo attivo (HEAD staccato). Fai git switch <ramo> e riprova."
  exit 1
fi

if [[ "$branch" == "main" ]]; then
  echo "Su main non si usa sync.sh: pubblica a mano come da SYNC.md, sezione Come si pubblica"
  exit 1
fi

case "$cmd" in
  pull)
    git fetch origin
    git pull --ff-only origin "$branch"
    git status -sb
    git log -1 --oneline
    ;;
  push)
    if [[ -z "$msg" ]]; then
      echo "Uso: ./sync.sh push \"messaggio commit\""
      exit 1
    fi
    git add -A
    if git diff --cached --quiet; then
      echo "Niente da committare."
      git status -sb
      exit 0
    fi
    git diff --cached --stat
    git commit -m "$msg"
    git push origin "$branch"
    git status -sb
    git log -1 --oneline
    ;;
  status)
    git fetch origin
    git status -sb
    git log -1 --oneline
    ;;
  *)
    echo "Uso (agisce sul ramo attuale: $branch):"
    echo "  ./sync.sh pull"
    echo "  ./sync.sh push \"messaggio\""
    echo "  ./sync.sh status"
    exit 1
    ;;
esac
