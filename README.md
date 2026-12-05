# Pick-le Research Lab

Pickle AI 미니앱의 공개 기능, 기술 PoC, 독립 아키텍처 연구를 위한 비공식 정적 사이트. 개인·회사 정보는 포함하지 않습니다.

## Local preview

```sh
python3 -m http.server 8080 --directory docs
```

http://localhost:8080 접속. 외부 라이브러리 및 API 키 불필요.

## Publish on GitHub Pages

저장소에 `docs/` 및 이 README, AGENTS.md를 커밋하고 main에 push합니다. GitHub Settings → Pages → Build and deployment → Deploy from a branch → main → /docs → Save. 기존 Pages 설정이 있다면 덮어쓰기 전에 확인하세요.

예상 URL: https://isurit.github.io/Pick-le/ (배포 성공 후에만 접근 가능)

`gh` CLI 인증 및 권한이 있는 환경에서는 `gh api --method POST repos/isurit/Pick-le/pages --input -`에 `{"source":{"branch":"main","path":"/docs"}}`를 전달해 신규 Pages를 설정할 수 있습니다. 기존 설정이 있는 경우 먼저 GET으로 확인하고 필요한 경우 PUT을 사용합니다. 공개 사이트에 비밀이나 개인정보를 올리지 마세요.

## Files
- `docs/index.html`: 15개 리서치 섹션
- `docs/technical-faq.html`: 23개 기술 질문, 공개 공유 화면 관찰, 실기 재현 절차
- `docs/style.css`: 반응형 문서 UI
- `docs/app.js`: 검색, 22개 PoC 검증 상태 및 메모, 로컬 저장, JSON 내보내기
- `AGENTS.md`: Codex 작업 규칙

검증 보드 데이터는 브라우저별 localStorage에 저장되며 서버 동기화되지 않습니다. 출처 목록 및 이전 조사 수치는 직접 실기 검증하지 않았으며 공식 원문 재확인이 필요합니다.
