# Task M900 #655 Stage 1 완료 보고서

2026-12-26 · [이슈 #655](https://github.com/postmelee/alhangeul-macos/issues/655) · [구현계획서](../plans/task_m900_655_impl.md)

## 후보 준비

네 번들에 0.2.10 빌드 28을 설정했다. 워크플로의 버전·이전 태그·엔진 기본값을 갱신했다. [릴리즈 기록](../release/v0.2.10.md)은 #656의 편집·미리보기 변화와 이전 공개판 운영 내역을 구분한다. 이전 노트의 개별 버전 링크는 유지하고 상단 최신 다운로드 버튼은 새 DMG에 맞췄다. Homebrew 안내는 tap 검증 뒤 변경한다.

## 로컬 검증

- main과 devel의 내용 인계 검사, README 배지, 엔진 빌드 정보, Studio 리소스, 네이티브 글꼴 매처, AppKit 의존성 검사 통과
- 네 Info.plist와 Debug 앱 0.2.10(28) 확인, XcodeGen과 Debug 빌드 및 Spotlight importer 통과
- KTX·request·exam_kor 첫 쪽 렌더링 성공. 표 겹침 진단이 출력되어 이 검사를 픽셀 일치 판정으로 사용하지 않았다.
- Quick Look 차트 회귀 검사 통과. 9쪽의 출력 방식 선택과 독립 PDF 대비 녹색 영역 비율 1.0055 확인
- 이전 버전 배너 및 최신 다운로드 경로, 상대 링크와 GitHub Release 본문 생성·형식 검사 통과

## 후속 검증

Release 패키지 빌드와 PR 검사를 모두 확인한 뒤 태그를 고정한다. 확장 사전 검사에서 휴지통의 과거 앱 경로가 탐지됐다. 개발용 등록은 없고 실제 공급자는 설치된 공개판 한 곳이었다. 서명본으로 설치 및 확장 상태를 다시 확인한다.
