#!/bin/sh

set -eu

mode="${1:-}"

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  exit 0
fi

hash_text() {
  if command -v shasum >/dev/null 2>&1; then
    shasum | awk '{print $1}'
    return
  fi

  if command -v sha1sum >/dev/null 2>&1; then
    sha1sum | awk '{print $1}'
    return
  fi

  if command -v md5 >/dev/null 2>&1; then
    md5 | awk '{print $NF}'
    return
  fi

  if command -v openssl >/dev/null 2>&1; then
    openssl sha1 | awk '{print $NF}'
    return
  fi

  awk 'BEGIN { print "engineering-retrospective-default-key" }'
}

workspace_key="$(pwd | hash_text)"
state_dir="${TMPDIR:-/tmp}/copilot-engineering-retrospective"
base_files_path="$state_dir/$workspace_key.files"
base_lines_path="$state_dir/$workspace_key.lines"

mkdir -p "$state_dir"

list_changed_files() {
  {
    git diff --name-only
    git diff --cached --name-only
    git ls-files --others --exclude-standard
  } | awk 'NF' | sort -u
}

count_changed_lines() {
  {
    git diff --numstat
    git diff --cached --numstat
  } | awk 'NF >= 2 { added += $1; deleted += $2 } END { print added + deleted + 0 }'
}

case "$mode" in
  session-start)
    list_changed_files > "$base_files_path"
    count_changed_lines > "$base_lines_path"
    exit 0
    ;;
  stop)
    :
    ;;
  *)
    exit 0
    ;;
esac

current_files="$(mktemp "$state_dir/current-files.XXXXXX")"
trap 'rm -f "$current_files"' EXIT INT TERM

list_changed_files > "$current_files"
current_lines="$(count_changed_lines)"

if [ -f "$base_files_path" ]; then
  new_files_count="$(comm -13 "$base_files_path" "$current_files" | awk 'NF { count += 1 } END { print count + 0 }')"
else
  new_files_count="$(awk 'NF { count += 1 } END { print count + 0 }' "$current_files")"
fi

if [ -f "$base_lines_path" ]; then
  base_lines="$(cat "$base_lines_path")"
else
  base_lines=0
fi

delta_lines=$((current_lines - base_lines))
if [ "$delta_lines" -lt 0 ]; then
  delta_lines=0
fi

if [ -f "$base_files_path" ] && comm -13 "$base_files_path" "$current_files" 2>/dev/null | grep -Eq '^docs/.+-retrospective\.md$'; then
  exit 0
fi

if [ "$new_files_count" -lt 2 ] && [ "$delta_lines" -lt 40 ]; then
  exit 0
fi

message="检测到本次会话新增了较大改动（新增变更文件 ${new_files_count} 个，新增差异行 ${delta_lines} 行）。如需沉淀工程复盘，可直接运行 /write-engineering-retrospective，或切换到 engineering-retrospective-writer agent。默认会写入 docs/<task>-retrospective.md。"
printf '{"systemMessage":"%s"}\n' "$message"