# 1-5 요건 문서 작성

> 단계: 1. 요건 정의 · 담당: 🤖 AI · 도구: [`spec-interview`](../../skills/spec-interview/SKILL.md) · 폼: [`spec-template.md`](../../skills/spec-interview/references/spec-template.md)

## 목적

「무엇이 되면 완료인가」를 글로 고정한다.

## 입력 → 산출물

인터뷰 결과 → `spec.md` (폼을 채운 요건 문서)

## 하는 일

| AI | 사람 |
|---|---|
| - 폼대로 쓴다. 대화에서 나오지 않은 빈 곳은 흔한 방식으로 가정하고 「가정」 절에 적는다<br>- 정말 중요한 미정만 `[미정: …]` 으로 남긴다 (최대 3개)<br>- 수용 기준은 Given / When / Then 으로 쓴다<br>- 어디서 테스트할지(테스트 지점)를 적고 확인받는다 | - 결정을 막는 가정을 하나씩 확인한다<br>- 나머지 가정은 「열린 질문」으로 옮긴다 |

## 넘어가는 기준

- [ ] 폼의 필수 절을 다 채웠다
- [ ] `[미정: …]` 이 3개 이하다
- [ ] 결정을 막는 가정을 사람이 확인했다
- [ ] 파일 경로 · 코드 같은 구현 세부가 들어 있지 않다

## 흔한 실수

- 「전부 좋아요」로 넘겨 가정이 확인되지 않은 채 남는다.
- 요건 문서에 구현 방법(파일 · 함수 · 라이브러리)을 섞는다. 요건은 「무엇」, 설계는 「어떻게」.

## 참고한 방식

- **Matt Pocock `to-spec`**: 새로 묻지 않고 지금까지의 대화를 스펙으로 정리한다. 쓰기 전에 「어느 경계에서 테스트할지」를 사람과 맞춘다. 문제와 해결을 사용자 관점에서 쓴다.
- **GitHub Spec Kit `specify`**: 미정 표시는 꼭 필요한 것만 최대 3개. 나머지는 합리적으로 가정하고 적어 둔다.
- **Kiro**: 수용 기준을 「언제 · 무엇을 하면 · 시스템은 어떻게 한다」 형식(EARS)으로 쓴다.

## 출처

- [mattpocock/skills · to-spec](https://github.com/mattpocock/skills/tree/main/skills/engineering/to-spec)
- [github/spec-kit · specify](https://github.com/github/spec-kit/blob/main/templates/commands/specify.md)
- [Kiro · Specs](https://kiro.dev/docs/specs/)
