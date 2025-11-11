#!/usr/bin/env bash

cmd="${1##*/}"
cmd="${cmd#-}"
path="$2"
mode="$3"

icon=""

case "$cmd" in
  nvim|vim) icon="" ;;
  node|npm|yarn|pnpm|bun) icon="" ;;
  python|python3|uvicorn|pytest) icon="" ;;
  go) icon="" ;;
  cargo|rustc) icon="" ;;
  ssh) icon="" ;;
  htop|btm|glances) icon="" ;;
  git|lazygit) icon="" ;;
  docker|docker-compose|podman) icon="" ;;
  bash|zsh|fish) icon="" ;;
esac

branch=""
if [ -n "$path" ]; then
  if branch_name=$(git -C "$path" rev-parse --abbrev-ref HEAD 2>/dev/null); then
    branch="  ${branch_name}"
  fi
fi

case "$mode" in
  --icon) printf "%s" "$icon" ;;
  --branch) printf "%s" "$branch" ;;
  *) printf "%s%s" "$icon" "$branch" ;;
esac
