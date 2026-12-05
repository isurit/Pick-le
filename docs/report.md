# 피클 미니앱 시스템 조사 보고서

조사 기준일 **2026년 12월 5일**

피클 미니앱의 생성, 실행, 공유와 운영을 조사했다. **직접 관찰**은 Safari에서 재현한 동작이나 첨부 코드 분석, **사용자 실험**은 작성자가 전달한 결과다. **공식 자료**, **공개 보도·사용 사례**, **피클 AI 답변**은 출처별로 표시했다. **미확인 사항**은 결론을 내릴 수 없는 범위이며, **남은 질문**은 추가 확인할 항목이다.

<a id="summary"></a>

## 핵심 요약

### 확인된 결과

- **실행.** Safari에서 피클 공유 페이지 안의 HTML 화면을 확인했다. [실행 환경과 UI](#architecture)
- **공유와 배포.** 작성자 데이터가 별도 PC에 표시됐다. 수정 뒤 같은 링크를 새로고침하면 V2와 기존 데이터가 함께 나타났고, 공유 해제 뒤 기존 링크는 접근 불가로 표시됐다. [데이터 공유](#q03) · [V2 반영](#q10) · [공유 해제](#q11)
- **보기 전용.** 비로그인 공유본에서 체크와 메모를 바꿀 수 있었지만 ‘저장됨’ 표시 후 새로고침하면 원래 값으로 돌아왔다. [Safari 검증](#q11)
- **첨부 HTML.** 제공된 단일 HTML 파일의 코드는 브라우저 `localStorage`를 사용한다. [파일 분석](#q14)

### 핵심 미확인 사항

- 모바일 앱의 렌더러와 서버 구성, 공유 데이터의 전달 방식, 첨부 HTML과 게시본의 동일 여부, 미니앱별 예약 실행과 외부 API의 지원 범위는 확인되지 않았다. [실행 환경](#architecture) · [API](#q04) · [예약 실행](#q19)

<a id="overview"></a>

## 제품과 회사

<a id="market"></a>
<a id="workflow"></a>
<a id="business"></a>
<a id="q16"></a>

### 제품과 회사 이력 · 공개 자료

- 미니앱 생성·공유는 국내에서 2026년 12월 2일 공개됐다고 보도됐다. 회화 암기장과 준비물 관리가 소개됐고, 공개 사용자 사례에서 대화로 수정하거나 하단 탭에 고정하는 흐름을 확인했다. [이데일리](https://m.edaily.co.kr/News/Read?mediaCodeNo=257&newsId=02004086645674912) · [ASAP 제작 사례](https://asapai.co.kr/p/pickle-miniapp/)
- Pickle, Inc.는 2024년 설립, 샌프란시스코 소재, YC Winter 2025 참가 기업이다. YC는 Daniel Park, Sanio Jung, Emmett Kim, Hojin Yu를 공동창업자로 소개한다. 초기 공개 제품은 화상회의용 AI 아바타였고, 이후 아시아 대상 개인 AI 에이전트로 제품을 확장했다. 국내 개인 AI 서비스는 2026년 10월 시작으로 보도됐다. [YC 기업 소개](https://www.ycombinator.com/companies/pickle-2) · [이데일리](https://m.edaily.co.kr/News/Read?mediaCodeNo=257&newsId=02004086645674912)
- 12월 3일 보도는 국내 출시 약 50일 기준 이용자 약 70만 명과 모바일인덱스가 추산한 11월 월간 활성 이용자 약 57.7만 명을 전했다. 두 수치는 집계 기준이 서로 다른 피클 서비스 이용 지표다. 미니앱 이용 규모는 확인되지 않았다. [이데일리](https://m.edaily.co.kr/News/Read?mediaCodeNo=257&newsId=02004086645674912) · [뉴시스](https://www.newsis.com/view/NISX20261203_0003894015)

<a id="architecture"></a>

## 실행 환경과 UI

<a id="runtime"></a>
<a id="ui"></a>
<a id="capabilities"></a>
<a id="independent"></a>
<a id="q02"></a>
<a id="web-observation"></a>

### 직접 관찰

- 2026년 12월 5일 macOS Safari에서 ‘와따따뚜겐 아케이드’ 공개 링크를 로그인 없이 열었다. 바깥 페이지에 ‘보기 전용’, 더 보기 메뉴에 공유·신고가 표시됐다. 안쪽 `about:srcdoc` HTML 문서의 점수·버튼·키보드 안내를 접근성 트리에서 확인했다. 준비물 체크리스트 V2 공유본에서도 같은 문서 형식과 보기 전용 표시를 확인했다. [공개 아케이드 사례](https://pickle.com/m/mrd3bjrrNxAoQ1JyaXgqdg) · [체크리스트 공유 실험](#q11)
- 사용자가 제공한 체크리스트 V2 첨부 파일에는 HTML·CSS·JavaScript가 포함돼 있다. [첨부 분석](#q14)

<a id="q01"></a>

### 공식 자료

- 12월 8일 시행 예정 개인정보 처리방침은 미니앱을 작은 웹페이지로 설명한다. 조사일 시행본의 미국 서부 AWS 설명은 서비스 데이터 저장에 관한 항목이다. [12월 8일 시행 예정본 §3.2·5](https://www.pickle.com/ko/privacy-policy) · [11월 30일 시행본 §7](https://www.pickle.com/ko/privacy-policy/2026-11-30)

<a id="pickle-ai-response"></a>
<a id="q20"></a>
<a id="q21"></a>

### 피클 AI 답변 · 독립 검증 전

- 채팅으로 단일 HTML을 요청할 수 있으며, React·TypeScript 프로젝트나 선언형 UI 명세는 제공하지 않는다고 답했다.
- 제작자 모바일 앱에서 입력·저장과 일부 기기 연동이 가능하고 **⋯ → 공유 → 보기 전용 링크**에서 만든 웹 공유본의 저장·파일 전송은 제한된다고 설명했다. 공개 사용자 사례는 대화 수정·하단 탭 고정을 보여 준다. 이름 변경, 탭 추가·제거, 공유, 삭제 메뉴의 정확한 구성과 OS별 차이는 확인하지 않았다. [대화 수정·탭 고정 사용자 사례](https://cafe.daangn.com/pikeul-naman-ui/posts/%ED%94%BC%ED%81%B4%EC%97%90-%EB%AF%B8%EB%8B%88%EC%95%B1-%EB%82%98%EC%99%94%EC%96%B4%EC%9A%94-%EB%A7%90%ED%95%98%EB%A9%B4-%EC%95%B1%EC%9D%B4-%EC%83%9D%EA%B2%A8%EC%9A%94-jvO5anmA)
- CSS·JS 애니메이션과 Canvas·WebGL을 지원한다고 답했다. 오디오는 사용자 탭 후 재생할 수 있고, iOS 웹 오디오 합성에는 일부 제한이 있을 수 있다고 설명했다.
- 외부 CDN·스크립트 실시간 로딩은 불가하고 필요한 코드는 HTML에 포함해야 한다고 답했다. Pretendard·Jua·Do Hyeon 등 기본 폰트와 파일을 포함한 추가 폰트도 언급했다.
- 실시간 카메라·마이크 스트림은 제한되며 파일·사진 선택과 iOS 촬영 업로드는 조건부로 가능하다고 답했다.

<a id="q22"></a>

### 미확인 사항

- 모바일 앱 내부의 WebView·Compose·A2UI 채택 여부, 원본 생성 기술, 기기와 서버의 로직 분담, 미니앱별 호스팅·격리 방식은 미확인이다. A2UI는 웹과 네이티브 렌더러를 모두 지원하는 프로토콜이므로 HTML 화면만으로 채택 여부를 판단할 수 없다. [A2UI 렌더러 문서](https://github.com/a2ui-project/a2ui/blob/main/docs/public/ecosystem/renderers.md)
- 공개 게임 화면에서 어떤 그래픽 API를 썼는지, 외부 라이브러리와 npm 빌드·번들을 지원하는지, 폰트·오디오·파일·기기 권한의 OS별 범위는 미확인이다. 별도 도메인의 게임·랭킹 사례로 피클 기본 런타임의 라이브러리나 DB 지원을 확인할 수 없다. [별도 도메인의 사용자 사례](https://cafe.daangn.com/pikeul-naman-ui/posts/%EB%AF%B8%EB%8B%88%EC%95%B1-%EA%B2%8C%EC%9E%84-%EB%A7%81%ED%81%AC%EC%98%88%EC%9A%94-AO3Mq2DA)
- 공식 UI 컴포넌트 목록, 직접 배치하는 편집기, 테마 토큰, 화면 라우팅 및 접근성 사양은 확인되지 않았다.

### 남은 질문

- 피클 앱과 공유 웹에서 같은 미니앱의 파일 선택·오디오 조작은 각각 어디까지 동작하는가?
- HTML 첨부가 실제 게시본에서 나온 것인지, 요청 시 다시 생성한 파일인지 구별할 수 있는가? [파일 분석](#q14)

<a id="data"></a>

## 데이터·입출력·API

<a id="integration"></a>
<a id="security"></a>
<a id="q03"></a>
<a id="packing-checklist-test"></a>
<a id="q06"></a>
<a id="q07"></a>

### 직접 관찰과 사용자 실험

- 작성자는 휴대폰에서 저장한 체크리스트 입력이 별도 PC에서 공유 링크를 열었을 때 표시됐다고 보고했다.
- 2026년 12월 5일 새 비공개 Safari 창에서 피클에 로그인하지 않고 V2 공유 링크를 열었다. 작성자의 체크 상태와 메모가 첫 화면에 표시됐다. 홍보용 공개 게임에서도 점수·버튼이 화면에 표시되는 것을 확인했다. [공개 화면 관찰](#q02) · [수신자 편집 실험](#q11)

<a id="q04"></a>

### 공식 자료

- 12월 8일 시행 예정 정책은 지도 화면을 열면 열람자 기기가 Google Maps Platform에서 지도를 불러온다고 설명한다. 제공자 표는 iTunes 미리듣기도 명시한다. 여기서 확인할 수 있는 것은 정책이 열거한 특정 연동의 동작이다. [시행 예정 정책 §3.2·5](https://www.pickle.com/ko/privacy-policy)
- 11월 30일 시행 개인정보 처리방침은 서비스 데이터의 일반 보관 원칙과 항목별 예외를 설명한다. 일반 백업 최대 35일, 진단 기록 아카이브 90일, 카드·연결 사용 기록 365일은 개별 항목의 기간이다. 미니앱 데이터에 같은 기간이 적용되는지는 확인되지 않았다. [시행본 §8–9](https://www.pickle.com/ko/privacy-policy/2026-11-30#retention) · [계정 삭제 도움말](https://www.pickle.com/help/account/delete-account)

<a id="q13"></a>
<a id="q05"></a>

### 미확인 사항

- 실시간 동기화, 공유 시점 스냅샷, 계정별 저장소와 공동 쓰기 방식은 확인되지 않았다. 첨부 HTML의 로컬 저장만으로 별도 PC의 첫 화면에 작성자 데이터가 표시된 현상을 설명할 수 없다. [첨부 HTML의 저장 방식](#q14)
- 미니앱 데이터의 영구 보관, 삭제·공유 해제 후 보존과 복구, CSV·JSON·PDF 다운로드, OS 공유 시트, 푸시·메시지, 외부 API 쓰기는 미확인이다.
- 임의 REST GET·POST, 개발자 SDK, CORS·외부 주소 제한, 서버 프록시, 웹훅·메일·캘린더 이벤트, WebSocket·SSE·MCP는 공개 지원 사양이 확인되지 않았다.
- 미니앱이 이용할 수 있는 별도 비밀 저장소, 제작자·수신자 권한의 위임 방식, 비밀을 클라이언트에 노출하지 않는 요청 경로는 확인되지 않았다. [에이전트 OAuth·Vault의 범위](#agent-credentials)

### 남은 질문

- 앱 화면과 공유 설정을 그대로 둔 채 작성자 메모만 바꾸면, 이미 열린 탭·새로고침·새 브라우저에서 각각 언제 새 값이 보이는가?
- 별도 피클 계정이 링크에서 값을 바꾸면 해당 계정 또는 작성자에게 유지되는가?
- 미니앱이 제작자가 지정한 HTTPS URL을 호출하거나 외부 이벤트를 받아 데이터를 갱신할 수 있는가?

<a id="release"></a>

## 수정·공유·배포

<a id="checklist"></a>
<a id="poc"></a>
<a id="projects"></a>
<a id="cost"></a>
<a id="roadmap"></a>
<a id="q10"></a>

### 사용자 실험 · V2 반영과 공유 해제

- 체크리스트 수정 후 기존 링크를 새로고침했더니 V2 화면과 기존 데이터가 함께 표시됐다.
- 제작자가 공유를 해제한 뒤 기존 링크에 ‘접근할 수 없는 링크’가 표시됐다. [생성·수정 공개 사용자 사례](https://cafe.daangn.com/pikeul-naman-ui/posts/%ED%94%BC%ED%81%B4%EC%97%90-%EB%AF%B8%EB%8B%88%EC%95%B1-%EB%82%98%EC%99%94%EC%96%B4%EC%9A%94-%EB%A7%90%ED%95%98%EB%A9%B4-%EC%95%B1%EC%9D%B4-%EC%83%9D%EA%B2%A8%EC%9A%94-jvO5anmA)

<a id="q11"></a>

### 직접 관찰 · 보기 전용 공유본

- **체크 변경.** 2026년 12월 5일 비공개 Safari에서 미체크 항목을 누르자 완료 수가 1/3에서 2/3으로 바뀌고 ‘저장됨’이 표시됐다. 같은 링크를 새로고침하자 1/3과 원래 체크 상태가 표시됐다.
- **메모 변경.** 임시 메모를 입력하고 저장하자 성공 안내가 표시됐다. 새로고침 후 작성자의 기존 메모가 표시됐다. 이 실험은 피클에 로그인하지 않은 웹 수신자 한 건의 결과다.

<a id="q14"></a>

### 첨부 HTML 분석

- `packing-checklist-v2.html`은 HTML·CSS·JavaScript를 한 파일에 포함한다. 코드는 항목과 메모를 `localStorage`에 쓰고 같은 키를 다시 읽어 값이 일치하면 성공 문구를 표시한다.
- 모의 실행에서 기존 저장소를 재사용하면 체크 상태와 메모가 복원됐고, 빈 저장소에서는 기본 항목과 빈 메모가 표시됐다. 외부 API 호출, 기기 간 동기화 코드, 작성자 메모가 포함된 초기 상태는 파일에서 확인되지 않았다. 공유본의 ‘저장됨’ 문구만으로 서버 반영이나 새로고침 후 보존을 판단할 수 없다.

<a id="q15"></a>

### 공식 자료 · 산출물 이용

- 조사일 시행 이용약관 §6은 이용자가 자신의 요청으로 생성된 산출물을 이용하는 조건을 다룬다. 호스팅된 미니앱의 유료 접근·결제·창작자 정산에 관한 공식 기능은 확인되지 않았다. 외부 판매 가능 여부는 구체적인 판매 방식과 산출물에 포함된 권리를 확인해야 한다. [11월 24일 시행 이용약관](https://pickle.com/ko/terms-of-service/2026-11-24) · [12월 8일 시행 예정 이용약관](https://www.pickle.com/ko/terms-of-service)

<a id="q12"></a>

### 미확인 사항

- 모든 수정이 같은 링크에 자동 반영되는지, 초안·게시 분리와 롤백이 있는지, 수신자가 버전을 고정하거나 복제할 수 있는지는 미확인이다.
- 공유 해제가 이미 열린 탭에 반영되는 시점, 재공유 시 이전 링크의 동작, 자동 만료와 공유 대상 지정은 미확인이다.
- 첨부를 받은 경로, 공식 코드 내보내기 메뉴, 게시본과 첨부의 동일성, 전체 프로젝트·Git 연동 및 독립 배포는 확인되지 않았다.

### 남은 질문

- 공유 해제 후 열린 탭은 새로고침 전까지 무엇을 표시하는가? 재공유하면 이전 주소와 새 주소는 각각 어떻게 동작하는가?
- 제작자가 UI만 바꾸는 경우와 데이터 항목을 바꾸는 경우, 기존 링크와 저장된 데이터가 동일하게 유지되는가?

<a id="reliability"></a>

## 성능·모델·자동화

<a id="automation"></a>
<a id="q08"></a>
<a id="q09"></a>

### 직접 관찰

- 공개 공유 뷰어에 로딩과 새로고침을 안내하는 실패 상태가 표시되는 경우를 관찰했다. 로딩 시간과 실패율을 통제해 측정한 결과는 없다. [공유 화면 관찰](#q02)

<a id="q17"></a>
<a id="q19"></a>

### 공식 자료

- 조사일 시행 개인정보 처리방침에는 Google·OpenAI·Anthropic·xAI 등이 서비스 전반의 AI 제공사로 열거된다. 미니앱 생성이나 수정에 특정 모델이 쓰이는지는 이 목록에서 확인할 수 없다. [시행본 §5–6](https://www.pickle.com/ko/privacy-policy/2026-11-30#ai)
- 공식 예약 도움말의 확인 범위는 개인 에이전트가 실행하는 작업이다. [에이전트 예약 기능](#agent-scheduling)

<a id="q18"></a>

### 미확인 사항

- 생성·수정 모델 이름과 라우팅, 미니앱 안에서 AI 호출 기능을 추가하는 방식, 자체 API 키·로컬 모델 연결은 미확인이다.
- 미니앱을 닫거나 피클 앱을 강제 종료한 후 백그라운드 실행, 미니앱별 cron, 예약 작업의 미니앱 저장소 갱신, 이벤트 트리거와 실행 한도는 확인되지 않았다.
- 타임아웃·자동 재시도, 오프라인 캐시, 연결 복구 시 입력 보존과 중복 저장 방지, 개발자 오류 로그와 가용성 보장은 확인되지 않았다.

### 남은 질문

- 에이전트 예약 작업이 미니앱 저장소에 실제로 쓰는가? 실행 이력과 미니앱에 남은 값을 따로 확인할 수 있는가?
- 미니앱을 열지 않고도 외부 이벤트나 정기 작업으로 데이터가 바뀌는가?

### 프로젝트 적용 아이디어

- 정기 갱신형 화면은 **스케줄러 → 서버 작업 → 결과 저장 → 앱 화면**으로 설계할 수 있다. 일정 요약처럼 해석이 필요한 작업에서 LLM을 호출하고, 체크·메모 같은 사용자 입력은 조작 시점에 저장한다. 피클 미니앱의 내부 구현은 공개 자료에서 확인되지 않았다.

<a id="compare"></a>

## 유사 앱 제작 도구

<a id="alternatives"></a>
<a id="q23"></a>

### 공식 자료로 확인한 차이

- **Claude Artifacts**는 대화에서 상호작용 콘텐츠를 만들고 링크로 게시할 수 있다. 조건에 맞는 수신자는 복사해서 편집할 수 있다. [Claude 공유 문서](https://support.claude.com/en/articles/9547008-share-artifacts)
- **Gemini Canvas**는 코드 편집, 콘솔과 변경 이력, 공유본 복사 및 앱 데이터 관련 화면을 안내한다. [Google Canvas 문서](https://support.google.com/gemini/answer/16047321?hl=en)
- **Lovable**은 GitHub로 코드를 내보내고 양방향으로 동기화할 수 있다. 로컬 개발과 외부 배포를 지원한다. [Lovable GitHub 문서](https://docs.lovable.dev/integrations/github)
- **앱인토스**는 토스 앱 안에 서비스를 출시하는 플랫폼이다. 출시 심사·운영·정산 절차가 문서화돼 있다. [앱인토스 개발자센터](https://developers-apps-in-toss.toss.im/)

### 남은 질문

- 피클 미니앱에서도 코드 이전, 공유본 복제, 독립 배포, 판매·정산을 위한 제작자 기능이 제공되는가? [피클의 내보내기 조사](#q14) · [피클의 판매·정산 조사](#q15)

<a id="agent"></a>

## 개인 AI 에이전트 참고 자료

<a id="identity"></a>
<a id="findings"></a>

### 출처와 적용 범위

- 위키독스가 인용한 Pickle.com 도메인, 공식 도움말, Credential Enclave 저장소가 동일 제품으로 확인된다. 비공식 매뉴얼의 마지막 편집일인 11월 24일은 미니앱 공개일인 12월 2일보다 앞선다. 이 장의 기능과 자료는 **개인 에이전트**에 관한 것이다. [위키독스 책 소개](https://wikidocs.net/book/21970) · [피클 공식 도움말](https://www.pickle.com/help/)

<a id="agent-task"></a>
<a id="agent-credentials"></a>
<a id="agent-scheduling"></a>

### 공식 자료와 공개 소스

- **작업 위임.** 웹·전화 작업의 진행 상태를 작업 카드에서 보거나 취소할 수 있다. 이미 제출된 예약·결제의 확정 상태는 외부 서비스에서 확인해야 한다. [작업 위임](https://www.pickle.com/help/tasks/delegate) · [진행·취소](https://www.pickle.com/help/tasks/check-and-cancel)
- **연동과 자격증명.** 공식 자료는 Google·Microsoft·Slack·Notion 등의 계정 연결, Exa·Serper 검색, Google Maps Platform·카카오맵·TMAP 조회를 설명한다. 공개 Credential Enclave 설계에서 지원되는 OAuth 토큰은 Enclave 안에서 사용되며, 작업에 필요한 응답 데이터는 에이전트로 전달될 수 있다. Vault 로그인 값은 사이트 입력에 필요한 필드가 실행 환경에 전달된다. 연결 해제 뒤에도 기존 대화·기억이나 원격 브라우저의 로그인 세션이 남을 수 있다. [조사일 시행 정책 §3·5·7](https://www.pickle.com/ko/privacy-policy/2026-11-30) · [연결 해제](https://www.pickle.com/help/connect/disconnect)
- **접근 로그.** 보호 경로에서는 자격증명을 쓰기 전에 기록을 남기고 1년 보존한다고 설명한다. 접근 기록으로 외부 작업이 성공했는지나 미니앱 데이터의 보존 기간을 판단할 수 없다. [접근 로그 설명](https://www.pickle.com/help/privacy/activity)
- **기억과 예약.** 기억을 확인·수정할 수 있다. 예약 작업은 한 번 또는 매일·매주·매월 실행할 수 있고 일시정지·변경·삭제·실행 이력 확인이 가능하다. 영어 안내에서는 사용자 요청 예약 작업이 사용량에 포함되고 한도 도달 시 실행을 건너뛸 수 있다고 설명한다. [제품 소개](https://www.pickle.com/help/start/what-is-pickle) · [예약 작업](https://www.pickle.com/help/tasks/scheduled) · [사용량 안내](https://pickle.com/help/credits/usage-credits)

### 미확인 사항

- 매뉴얼의 고정 커밋 `cff16a3`과 공개 저장소에서 설명하는 v2.4.0 이후에는 로그 검증 방식에 차이가 있다. 실제 계정의 실행 버전은 확인되지 않았다. 아침 브리핑 기본값과 한도 주기는 언어·시점별 안내가 달라 한국 계정 전체에 일반화할 수 없다. [고정 커밋 README](https://raw.githubusercontent.com/pickle-com/credential-enclave/cff16a343bf5bb7953e5b65df6ab3600107e127d/README.md) · [공개 소스 버전 조건](https://github.com/pickle-com/credential-enclave#what-the-source-does-not-guarantee) · [매뉴얼 개정 기록](https://wikidocs.net/498492)

<a id="sources"></a>

## 조사 범위와 출처

<a id="verification"></a>
<a id="version"></a>

### 공식 문서의 적용 시점

- 조사 기준일에는 한국어 이용약관 11월 24일 시행본과 개인정보 처리방침 11월 30일 시행본을 적용했다. 미니앱 지도·음악 미리듣기는 당시 12월 8일 시행 예정본에 기재된 내용으로 표시했다. [11월 24일 이용약관](https://pickle.com/ko/terms-of-service/2026-11-24) · [11월 30일 개인정보 처리방침](https://www.pickle.com/ko/privacy-policy/2026-11-30) · [12월 8일 시행 예정 개인정보 처리방침](https://www.pickle.com/ko/privacy-policy)

<a id="chapters"></a>

### 위키독스 매뉴얼의 장별 참고 범위

- [책 소개](https://wikidocs.net/book/21970) · 대상 도메인, 작성자, 편집 시점.
- [01. 시작 전 확인](https://wikidocs.net/471753) · 개인 에이전트의 계정과 지역 조건.
- [02. 대화와 음성 통화](https://wikidocs.net/471754) · 에이전트의 입력과 요청 수정.
- [03. 작업 위임](https://wikidocs.net/471755) · 웹·전화 도구와 작업 카드.
- [04. 예약과 결제](https://wikidocs.net/471756) · 외부 업체 거래의 승인과 확정.
- [05. 연결 계정과 Vault](https://wikidocs.net/471757) · 계정 연결, 로그인 저장과 권한 해제.
- [06. 기억과 예약 작업](https://wikidocs.net/471758) · 기억 관리와 예약 실행.
- [07. 개인정보와 공유](https://wikidocs.net/471759) · 에이전트의 정보 전달 범위.
- [08. 오류·중단·복구](https://wikidocs.net/471760) · 작업 취소와 이미 처리된 외부 거래.
- [09. 실전 요청 예시](https://wikidocs.net/471761) · 작성자가 구성한 사용 예시.
- [10. 사용량과 점검표](https://wikidocs.net/471762) · 언어·지역별 한도 비교.
- [11. 에이전트 구조와 증거 수준](https://wikidocs.net/491190) · 도구와 자격증명의 경계.
- [12. 웹·음성·기억·예약 작업](https://wikidocs.net/491191) · 기능별 처리 단계.
- [13. Vault·키 위임·Nitro Enclave](https://wikidocs.net/491192) · 암호화 보관과 사이트 입력 시 전달.
- [14. OAuth와 외부 데이터](https://wikidocs.net/491193) · 토큰과 요청 응답 데이터의 처리 범위.
- [15. 접근 로그와 검증의 한계](https://wikidocs.net/491194) · 사용 전 기록과 작업 성공의 차이.
- [16. 위협 모델과 검증](https://wikidocs.net/491195) · 공개 코드와 문서 분석.
- [17. 첫 작업 맡기기](https://wikidocs.net/493290) · 검색·문의·확정의 차이를 보여 주는 예시.
- [18. 업데이트 노트](https://wikidocs.net/498492) · 약관 시행일과 문서 표현 차이.
- [19. 다른 AI 에이전트와 비교](https://wikidocs.net/498581) · ChatGPT Work·Claude Cowork·Manus·Gemini Apps와의 에이전트 기능 비교.
