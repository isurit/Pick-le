# Pick-le Research Lab

[피클 미니앱 통합 조사 보고서](https://isurit.github.io/Pick-le/) · [Markdown 원본](docs/report.md)

제품, 실행 환경, 데이터·입출력·API, 공유·배포, 자동화에 관한 기존 23개 질문을 주제별로 정리했습니다. 위키독스와 공식 도움말에서 확인한 개인 에이전트 기능은 본문 안의 참고 절에 정리합니다.

## 로컬에서 읽기

```sh
python3 -m http.server 8080 --directory docs
```

http://localhost:8080 에서 열 수 있습니다.

## 보고서 수정

`docs/report.md`를 수정하고 Ruby의 RDoc Markdown 렌더러로 HTML을 갱신합니다.

```sh
ruby scripts/render-report.rb
ruby scripts/render-report.rb --check
```

## 배포

GitHub Pages는 `main` 브랜치의 `/docs`를 게시합니다. Pages는 Markdown 원본에서 생성한 `docs/index.html`을 게시합니다. 이전 상세 분석과 매뉴얼 페이지 주소는 통합 보고서로 이동합니다.
