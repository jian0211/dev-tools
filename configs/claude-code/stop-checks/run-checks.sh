#!/usr/bin/env bash
# Claude Code Stop hook.
# .claude/checks.txt 의 명령을 위에서부터 돌리고, 하나라도 실패하면 exit 2 로 종료를 막는다.
# exit 2 일 때 stderr 가 Claude 에게 전달되므로, 실패 출력의 끝부분을 stderr 로 보낸다.
set -u

project_dir="${CLAUDE_PROJECT_DIR:-$PWD}"
checks_file="$project_dir/.claude/checks.txt"

# 검사 목록이 없는 프로젝트에서는 아무것도 막지 않는다.
[ -f "$checks_file" ] || exit 0

cd "$project_dir" || exit 0

while IFS= read -r cmd || [ -n "$cmd" ]; do
  case "$cmd" in
    '' | '#'*) continue ;;
  esac
  # 명령이 검사 목록 파일을 stdin 으로 읽어 버리지 않도록 /dev/null 을 준다.
  if ! output=$(bash -c "$cmd" </dev/null 2>&1); then
    {
      echo "검사 실패: $cmd"
      echo "--- 출력 (마지막 40줄) ---"
      printf '%s\n' "$output" | tail -n 40
      echo "---"
      echo "고친 뒤 같은 명령을 다시 돌려 통과를 확인하세요. 같은 실패가 반복되면 멈추고 사람에게 보고하세요."
    } >&2
    exit 2
  fi
done <"$checks_file"

exit 0
