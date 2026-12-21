# stop-checks (Claude Code)

> 스텝: [3-6 빠른 검사](../../../workflow/steps/3-6-fast-checks.md) · 강도 3 (설정으로 강제) · 상태: trial

Claude 가 작업을 끝내려 할 때마다 검사 목록을 돌리고, **하나라도 실패하면 끝내지 못하게** 막는다.
실패 출력은 Claude 에게 그대로 전달되어 Claude 가 고치고 다시 시도한다.

스킬 [`verify-before-done`](../../../skills/verify-before-done/SKILL.md) 이 「말로 지키게」 하는 것이라면, 이것은 「지키지 않으면 못 끝나게」 하는 장치다.

## 설치 (프로젝트 단위)

```bash
# 프로젝트 루트에서
mkdir -p .claude/hooks
cp <dev-tools>/configs/claude-code/stop-checks/run-checks.sh .claude/hooks/
chmod +x .claude/hooks/run-checks.sh
cp <dev-tools>/configs/claude-code/stop-checks/checks.example.txt .claude/checks.txt
# .claude/checks.txt 를 프로젝트의 검사 명령으로 고친다
```

`settings.example.json` 의 `hooks` 부분을 `.claude/settings.json` 에 합친다. 이미 `hooks.Stop` 이 있으면 배열에 항목을 추가한다.

## 동작

| 상황 | 결과 |
|---|---|
| `.claude/checks.txt` 가 없음 | 아무것도 막지 않음 |
| 모든 명령 통과 | 정상 종료 |
| 한 명령이라도 실패 | 종료를 막음 (exit 2). 실패 명령과 출력 마지막 40줄을 Claude 에게 전달 |

## 주의

- **빠른 검사만 넣는다.** 끝낼 때마다 돈다. 몇 분 걸리는 전체 테스트는 CI 에 맡긴다.
- **예외가 없는 규칙만 넣는다.** 「가끔은 괜찮은」 규칙은 규칙 문서(`AGENTS.md` / `CLAUDE.md`)에 둔다.
- **무한 반복 방지**: Claude Code 는 Stop hook 이 연속으로 계속 막으면 일정 횟수 뒤 강제로 멈춘다. 그래도 고칠 수 없는 실패(환경 문제 등)라면 `checks.txt` 에서 그 줄을 잠시 주석 처리한다.
- 지켜보지 않고 돌리는 작업일수록 효과가 크다. 대화하며 작업할 때 번거로우면 `checks.txt` 를 비워 둔다.

## 다른 도구

Codex · Cursor 등은 hook 방식이 달라 아직 예시가 없다. 대신 스킬 `verify-before-done` 을 쓴다.

## 참고

- [Claude Code Hooks](https://code.claude.com/docs/en/hooks)
- [Claude Code Best practices](https://code.claude.com/docs/en/best-practices)
