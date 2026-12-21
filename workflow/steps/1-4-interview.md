# 1-4 인터뷰 (모호함 해소)

> 단계: 1. 요건 정의 · 담당: 🤝 함께 · 도구: [`spec-interview`](../../skills/spec-interview/SKILL.md)

## 목적

정해지지 않은 결정을 모두 드러내고, 사람과 AI가 같은 그림을 갖게 한다.

## 입력 → 산출물

아이디어 · 초안 · 요청 한 줄 → 결정 목록이 모두 닫힌 「공유된 이해」 (+ 용어 정리)

## 하는 일

| AI | 사람 |
|---|---|
| - 코드 · 문서에서 찾을 수 있는 사실은 먼저 직접 찾는다 (사람에게 묻지 않는다)<br>- 결정할 것을 목록(트리)으로 만들고, 앞선 결정이 정해진 것만 질문한다<br>- 질문마다 선택지와 추천답을 붙인다. 「응」만으로 추천이 채택되게 쓴다<br>- 사람 말과 코드가 어긋나면 바로 짚는다 | - 판단 · 취향 · 우선순위만 답한다<br>- 마지막 요약을 보고 「맞다」를 확인한다 |

## 질문 방식 3가지

| 방식 | 어떻게 | 맞는 상황 |
|---|---|---|
| 한 번에 하나 | 질문 1개 + 추천 → 답 → 다음 | 답하는 사람의 부담을 줄이고 싶을 때 (기본값) |
| 라운드 | 지금 답할 수 있는 질문을 번호 붙여 한꺼번에 | 결정이 많고 서로 독립적일 때 |
| 상한 있는 점검 | 영향 × 불확실성 순으로 최대 5개 | 이미 초안이 있고 빈칸만 메울 때 (1-6 에 가까움) |

## 넘어가는 기준

- [ ] 지금 물을 수 있는 질문이 더 없다 (열린 결정 0, 사실 조회 끝, 숨은 가정 없음)
- [ ] 사람이 요약을 보고 공유된 이해를 확인했다

## 흔한 실수

- 찾으면 되는 사실을 사람에게 묻는다.
- 다른 질문의 답에 기대는 질문을 같은 묶음에 넣는다.
- 끝나는 조건 없이 인터뷰를 이어 간다.

## 참고한 방식

- **Matt Pocock `grilling`**: 결정을 나무처럼 펼친다. 앞선 결정이 정해져 지금 답할 수 있는 질문만 한 라운드에 묻고, 질문마다 추천답을 붙인다. 사실은 에이전트가 새 맥락에서 따로 찾아본다. 열린 갈래가 없어지면 끝낸다.
- **Harper Reed**: 질문은 한 번에 하나만. 아이디어를 다듬은 뒤 스펙 파일로 넘어간다.
- **GitHub Spec Kit `clarify`**: 스펙을 여러 영역으로 나눠 빈칸을 찾고, 영향이 큰 순서로 최대 5개만 묻는다. 답이 나올 때마다 바로 스펙에 반영한다.
- **Anthropic**: 「스펙을 쓸 수 있을 때까지 인터뷰하라」고 시킨 뒤, 구현은 새 세션에서 한다.

## 출처

- [Claude Code Best practices](https://code.claude.com/docs/en/best-practices)
- [mattpocock/skills · grilling](https://github.com/mattpocock/skills/tree/main/skills/productivity/grilling)
- [Harper Reed · My LLM codegen workflow atm](https://harper.blog/2025/02/16/my-llm-codegen-workflow-atm/)
- [github/spec-kit · clarify](https://github.com/github/spec-kit/blob/main/templates/commands/clarify.md)
