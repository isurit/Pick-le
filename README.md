# Pick-le Research Lab

Pickle AI 미니앱의 제품 구조, 실행 환경, 데이터, API, 권한과 배포 방식을 다루는 한국어 기술 조사 보고서입니다.

- [조사 보고서](https://isurit.github.io/Pick-le/)
- [상세 기술 분석 · 23개 질문](https://isurit.github.io/Pick-le/technical-faq.html)
- [위키독스 매뉴얼 교차 검토 · 20개 항목](https://isurit.github.io/Pick-le/manual-review.html)

공개 공유 사례의 브라우저 관찰, 공식 문서와 보도, 미확인 항목을 구분합니다.

## 로컬에서 읽기

```sh
python3 -m http.server 8080 --directory docs
```

http://localhost:8080 에서 열 수 있습니다.

## 배포

GitHub Pages는 `main` 브랜치의 `/docs`를 게시합니다. 보고서 본문은 `docs/index.html`, 상세 분석은 `docs/technical-faq.html`에 있습니다.
