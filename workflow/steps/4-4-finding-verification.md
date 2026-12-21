# 4-4 지적 검증 · 심각도 정렬

> 단계: 4. 리뷰·검증 · 담당: 🤖 AI · 도구: [`finding-verifier`](../../skills/finding-verifier/SKILL.md)

## 목적

리뷰가 쏟아낸 지적 중 진짜만 남겨, 사람의 주의를 아낀다.

## 입력 → 산출물

리뷰 지적 목록 (AI 리뷰 · 사람 리뷰 · 도구 출력 무엇이든) + 변경 내용 → 확인된 지적만 심각도순으로 정리한 표 + 판단 보류 목록

## 하는 일

| AI | 사람 |
|---|---|
| - 지적마다 코드 위치를 찾아 진짜인지 따로 확인한다 (리뷰어의 추론을 믿지 않고 코드로)<br>- 확인됨 / 반박됨 / 판단 불가 로 나누고, 반박된 것은 버린다<br>- 같은 지적은 합친다<br>- 확인된 것을 「머지 전 수정 · 사소 · 원래 있던 문제」로 나눈다 | - 「판단 불가」 목록만 본다<br>- 같은 종류의 지적이 반복되면 규칙 문서에 추가한다 |

## 심각도 3단계

| 등급 | 뜻 | 처리 |
|---|---|---|
| 🔴 머지 전 수정 | 이 변경이 만든 버그 · 명백한 규칙 위반 | 고친 뒤 다시 검사 |
| 🟡 사소 | 고치면 좋지만 동작에 영향 없음 | 선택 |
| 🟣 원래 있던 문제 | 이 변경 전부터 있던 버그 | 별도 작업으로 |

## 넘어가는 기준

- [ ] 🔴 0건, 또는 남은 🔴 에 대해 사람이 명시적으로 판단했다
- [ ] 「판단 불가」 목록을 사람이 봤다

## 흔한 실수

- 지적을 확인 없이 바로 고친다 (틀린 지적을 따라 멀쩡한 코드를 망가뜨린다).
- 확인하지 못한 지적을 「머지 전 수정」에 넣는다 → 「판단 불가」로 분리한다.
- 결과가 비어 있는 것을 「지적 0건」으로 읽는다. 검증이 돌았는지부터 본다.

## 참고한 방식

- **Anthropic `code-review` 명령**: 여러 리뷰어가 찾은 문제마다 별도 에이전트를 띄워 「정말 문제인지」 다시 확인하고, 확인되지 않은 것은 버린다. 「확실하지 않으면 올리지 않는다」가 원칙. 스타일 지적은 올리지 않는다.
- **Claude Code Review**: 찾기 → 확인 → 순위 → 게시 순서. 심각도를 「중요 · 사소 · 원래 있던 문제」 3단계로 나눈다.
- **obra/superpowers `receiving-code-review`**: 지적을 받으면 바로 따르지 않는다. 자기 말로 다시 정리하고, 코드로 확인하고, 이 코드베이스에 맞는지 판단한 뒤 반영하거나 근거를 들어 반박한다. 반영은 하나씩, 매번 테스트한다.

## 출처

- [anthropics/claude-plugins-official · code-review](https://github.com/anthropics/claude-plugins-official/blob/main/plugins/code-review/commands/code-review.md)
- [Claude Code · Code Review](https://code.claude.com/docs/en/code-review)
- [obra/superpowers · receiving-code-review](https://github.com/obra/superpowers/tree/main/skills/receiving-code-review)
