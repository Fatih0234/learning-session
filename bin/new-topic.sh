#!/usr/bin/env bash
# bin/new-topic.sh — Create a new local topic workspace from this template.
#
# Usage: bin/new-topic.sh <topic-slug> [parent-dir] [options]
#
# Arguments:
#   <topic-slug>   Required. Kebab-case name for the topic.
#   [parent-dir]   Optional. Defaults to the parent of the template dir.
#
# Options:
#   --no-git         Skip the initial git init / commit in the new workspace.
#   --track-template Add the template's GitHub as the new workspace's git origin.
#   -h, --help       Show this help.
#
# This script does NOT change your shell's working directory.
# Use the `newtopic` shell function (installed in your zshrc) to do that.

set -euo pipefail

usage() {
  sed -n '2,20p' "$0"
}

topic=""
parent=""
init_git=true
track_template=false

while [[ $# -gt 0 ]]; do
  case "$1" in
    -h|--help) usage; exit 0 ;;
    --no-git) init_git=false; shift ;;
    --track-template) track_template=true; shift ;;
    -*) echo "unknown option: $1" >&2; usage >&2; exit 1 ;;
    *)
      if [[ -z "$topic" ]]; then topic="$1"
      elif [[ -z "$parent" ]]; then parent="$1"
      else echo "too many positional args: $1" >&2; usage >&2; exit 1
      fi
      shift ;;
  esac
done

if [[ -z "$topic" ]]; then
  echo "error: <topic-slug> is required" >&2
  usage >&2
  exit 1
fi

if ! [[ "$topic" =~ ^[a-z0-9]+(-[a-z0-9]+)*$ ]]; then
  echo "error: topic-slug must be kebab-case (a-z, 0-9, hyphens)" >&2
  exit 1
fi

template_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
parent="${parent:-$(dirname "$template_dir")}"
dest="$parent/learning-$topic"

if [[ -e "$dest" ]]; then
  echo "error: $dest already exists" >&2
  exit 1
fi

mkdir -p "$parent"
cp -R "$template_dir" "$dest"

# Clean state the new workspace should NOT inherit from the template
rm -rf "$dest/.git" "$dest/.DS_Store" 2>/dev/null || true
[[ -d "$dest/.pi/todos" ]] && rm -rf "$dest/.pi/todos"

if $init_git; then
  ( cd "$dest" \
    && git init -b main >/dev/null \
    && git add -A >/dev/null \
    && git commit -q -m "Initial topic: $topic" )
fi

if $track_template; then
  ( cd "$dest" \
    && git remote add origin "https://github.com/Fatih0234/learning-session.git" 2>/dev/null || true )
fi

echo "✅ created: $dest"
echo "next:    cd $dest"
