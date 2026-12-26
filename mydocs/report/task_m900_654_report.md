# Task M900 #654 최종 결과 보고서

[이슈 #654](https://github.com/postmelee/alhangeul-macos/issues/654) · Release Operations · 2026-12-26 · 4단계

## 작업 요약
Studio 첫 화면의 대기 방식이 바뀌어 중단된 [동기화](https://github.com/postmelee/alhangeul-macos/actions/runs/51742992349)를 복구했다. v0.9.2에서 [rhwp v0.9.3](https://github.com/edwardkim/rhwp/releases/tag/v0.9.3) 커밋 d29161a12171a8dab4982089752b25414fd2bd4f로 올렸다.

| 파일 | 내용 |
|---|---|
| scripts/studio-initial-render-adapter.mjs 및 호환성 테스트 | 기존 순차 대기와 새 일괄 대기를 구분하고 필수 처리 누락과 혼합을 거부 |
| RustBridge/Cargo.toml, Cargo.lock, rhwp-core.lock, RhwpCoreBuildInfo.swift | 양 아키텍처 빌드와 출처 고정. C 헤더와 심볼 유지 |
| scripts/sync-rhwp-studio.sh, scripts/ci, HostApp 리소스 | 실제 WASM에 맞는 JS와 해시 검증, 내장 Studio와 테스트용 렌더 트리 갱신 |
| Shared/FontLibrary, README, THIRD_PARTY_LICENSES.md, Legal | 11개 모듈 기반 매처, 배지, 엔진 및 글꼴 고지 갱신 |
| HwpPageImageRenderer.swift, quicklook_raw_svg_regression.swift | 차트 테두리와 축의 얇은 선 속성 처리 및 거부 경계 검사 |

## 검증과 한계
[1단계](../working/task_m900_654_stage1.md) 어댑터 34개, [2단계](../working/task_m900_654_stage2.md) 코어·Studio 원본 대조와 렌더 트리 검사 21개, 첫 화면 6회와 문서 생명주기 43개, [3단계](../working/task_m900_654_stage3.md) 앱 빌드와 샘플 3개, 출력·검색 정책 83개를 통과했다. 기존 시험지 이미지와 일부 자간 차이가 남는다.

일괄 승인에 따라 devel 병합 후 [배포 #655](https://github.com/postmelee/alhangeul-macos/issues/655)에서 확장 등록 사전 검사와 서명·설치·업데이트를 추적한다.

[4단계](../working/task_m900_654_stage4.md)에서 최초 CI가 발견한 차트 누락을 수정했다. Quick Look PNG·PDF와 확장 선택 검사가 통과했다. 독립 PDF와 동일하게 녹색 막대 6개가 확인됐다. 개발용 등록 정리 후 실제 확장 공급자는 설치본 하나이며, 휴지통의 이전 앱 이름은 환경 사전 검사에 남아 있다.
