# 3-6 ◆ 빠른 검사 (lint · 타입 검사 · 단위 테스트)

> 단계: 3. 구현 · 담당: 🤖 AI · 도구: [`verify-before-done`](../../skills/verify-before-done/SKILL.md) (말로 지키기) · [`stop-checks`](../../configs/claude-code/stop-checks/README.md) (설정으로 강제)

## 목적

AI가 「통과」라고 말하는 대신, 통과/실패가 나오는 검사를 실제로 돌려 증명하게 한다.

## 입력 → 산출물

변경된 코드 → 검사 결과 (실행한 명령 + 출력 요약)

## 하는 일

| AI | 사람 |
|---|---|
| - 검사 명령을 찾아 실제로 돌린다<br>- 실패하면 고치고 다시 돌린다<br>- 결과를 「명령 + 출력」으로 보고한다 | - 프로젝트의 검사 명령을 `AGENTS.md` / `CLAUDE.md` 에 한 줄로 적어 둔다<br>- 강제 강도를 고른다 (아래) |

## 강제 강도 3단계

| 강도 | 방법 | 누가 판정 | 이 저장소의 도구 |
|---|---|---|---|
| 1 | 프롬프트 · 스킬로 시키기 | AI 자신 | `verify-before-done` |
| 2 | 목표 판정 (매 턴 별도 모델이 확인) | 다른 모델 | — |
| 3 | 종료 시 검사를 돌리는 hook (실패하면 종료를 막음) | 스크립트 (항상 같은 결과) | `stop-checks` |

지켜보지 않고 돌리는 작업일수록 아래 단계로 갑니다. 단, hook 에는 **예외가 없는 규칙만** 넣습니다.

## 넘어가는 기준

- [ ] 실행한 명령과 출력이 남아 있다 (「테스트 통과」 한 줄은 증거가 아니다)
- [ ] 실패 0, 또는 남은 실패에 대해 사람이 판단했다

## 흔한 실수

- 예외가 많은 규칙(예: 「이름 있는 export 선호」)을 hook 에 넣는다 → 규칙 문서에 둔다.
- AI 판단에 맡기는 hook(prompt 형)으로 강제하려 한다 → 결과가 매번 같지 않다. 강제는 명령(command) 형으로.
- 같은 실패를 끝없이 고친다 → 같은 실패 2번이면 멈추고 사람에게 보고.

## 참고한 방식

- **obra/superpowers `verification-before-completion`**: 「완료 · 수정됨 · 통과」라고 말하기 전에 그걸 증명할 명령을 정하고, 처음부터 끝까지 새로 돌리고, 출력과 종료 코드를 읽고, 그다음에야 말한다. 증거 없는 확신 표현을 금지한다.
- **Claude Code 문서**: 검사 명령 한 줄을 규칙 문서에 적는 것이 가장 효과가 크다. 반드시 지켜야 하는 것은 hook 으로 강제한다. Stop hook 이 종료 코드 2를 내면 Claude 는 멈추지 못하고 다시 작업한다.

## 출처

- [obra/superpowers · verification-before-completion](https://github.com/obra/superpowers/tree/main/skills/verification-before-completion)
- [Claude Code Best practices](https://code.claude.com/docs/en/best-practices)
- [Claude Code Hooks](https://code.claude.com/docs/en/hooks)
