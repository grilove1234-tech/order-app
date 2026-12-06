# COZY 커피 주문 앱 — 14주차 과제 3

강의 자료의 주문하기/관리자 화면과 React·Vite / Express / PostgreSQL 구조를 적용한 학습용 풀스택 MVP입니다.

## 먼저 실행 결과를 체험하기
`COZY-demo.html`을 내려받아 Chrome 또는 Edge에서 여세요. 패키지 설치 없이 주문과 관리자 기능을 체험합니다. 이 파일은 별도의 오프라인 체험판이며, React 16 번들 및 동일 UI/도메인 로직을 사용합니다. 주문은 브라우저 localStorage에 보관되고 서버와 공유되지 않습니다. 브라우저가 파일의 저장소 접근을 제한하면 실행 중 메모리에만 유지됩니다. 새로 시작하려면 해당 파일의 브라우저 사이트 데이터를 지우세요.

## 실제 풀스택 실행 (Node.js 22, PostgreSQL 설치 필요)
1. PostgreSQL에서 `CREATE DATABASE coffee_order_db;`를 실행합니다 (pgAdmin 또는 psql). 이미 있으면 생략합니다.
2. `server/.env.example`을 `server/.env`로 복사하고 DB 접속 비밀번호를 설정합니다. 절대 .env를 공개하지 마세요.
3. 터미널 1에서 `cd server`, `npm install`, `npm start` 실행. 시작 시 스키마와 초기 메뉴를 자동 생성합니다. `http://localhost:3001/health`에서 DB 연결을 확인합니다.
4. 터미널 2에서 `cd ui`, `npm install`, `npm run dev` 실행. 브라우저에 표시된 Vite 주소(보통 `http://localhost:5173`)를 엽니다. `npm run build`로 배포 빌드를 생성합니다.
5. `node --test tests/domain.test.mjs` (프로젝트 루트)로 핵심 로직 테스트를 재현합니다.

## Render 배포 (실제 계정 연결 필요)
- 새 GitHub 저장소 `order-app`을 생성하고 이 프로젝트를 업로드합니다. `.env`와 `node_modules`는 제외합니다. 제공된 `order-app.bundle`은 선택사항이며 `git clone order-app.bundle order-app`으로 로컬 커밋 이력 복원이 가능합니다. ZIP을 풀어 사용해도 됩니다.
- Render 대시보드에서 **New → Blueprint**를 선택해 저장소와 연결하고 `render.yaml`을 사용합니다. DB와 Web Service, Static Site를 구성합니다. `VITE_API_URL` 입력이 필요하면 백엔드의 실제 URL을 확인하여 등록 후 프런트엔드를 다시 배포합니다. 이름 충돌 시 서비스 이름을 변경하세요. 무료 플랜 제공 여부와 비용은 실제 대시보드에서 확인한 후 진행하세요.
- 강의 방식대로 수동 배포하는 경우: PostgreSQL 생성 후 Web Service(root: `server`, build: `npm install`, start: `node index.js`)를 만들고 `DATABASE_URL`에 DB 내부 연결 URL을 설정합니다. Static Site(root: `ui`, build: `npm install && npm run build`, publish: `dist`)를 생성하고 `VITE_API_URL`에 실제 백엔드 주소를 입력합니다. 백엔드 `CORS_ORIGIN`에 실제 프런트엔드 URL을 넣어도 됩니다(권장). 서버/DB는 동일 지역에 설정합니다.
- 프런트엔드 URL에서 메뉴 주문, 관리자 화면의 주문 확인, 재고 차감, 제조 시작/완료, 새로고침 후 주문 유지까지 실제 서버에서 다시 검증하고 제출합니다.
- 인증·결제는 강의 범위에서 제외됐으므로 관리자 기능도 공개 상태입니다. 실습용 데이터만 사용하세요. 실제 서비스에는 관리자 인증/권한 검증이 필요합니다.

## 파일 구성
- `docs/PRD.md`: 요구사항 정의, 데이터 모델 및 API 설계
- `ui/`: React 18 + Vite 프런트엔드 및 메뉴 이미지
- `server/`: Express REST API, PostgreSQL 스키마, 환경변수 예시
- `tests/`: Node.js 핵심 로직 검사
- `docs/*-screen.png`: 브라우저 체험판 실제 실행 캡처
- `docs/test-*.txt`: 테스트 결과
- `render.yaml`: 배포 설정 초안

## 확인된 결과와 남은 작업
Node.js 핵심 로직 8개 통과. 브라우저 체험판 검사 10개 통과(브라우저 URL 이동 차단으로 HTML을 직접 로드했고, localStorage는 모의 저장소로 검증). npm 레지스트리 DNS 제한으로 React 18/Vite 빌드 및 Express/PostgreSQL 서버 연동은 미실행 상태입니다. PostgreSQL 연결, 실제 API 통합 테스트 및 공개 URL 배포는 아직 완료되지 않았습니다. GitHub의 기존 포트폴리오를 변경하지 않았으며 새 저장소 생성 권한과 Render 연결이 필요합니다. 메뉴 이미지 및 최종 예시 가격은 제공 강의 자료를 바탕으로 구성했고, 재고 초기값과 옵션 가격 등은 PRD에 명시했습니다. 주문 이력은 보존하고 삭제는 장바구니에서 지원합니다.
