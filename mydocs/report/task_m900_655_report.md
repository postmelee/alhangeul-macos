# Task M900 #655 결과 보고서

[이슈 #655](https://github.com/postmelee/alhangeul-macos/issues/655) · [수행계획서](../plans/task_m900_655.md) · [릴리즈 기록](../release/v0.2.10.md)

## 공개 결과

[알한글 v0.2.10](https://github.com/postmelee/alhangeul-macos/releases/tag/v0.2.10)이 2026년 12월 27일 02:38에 공개됐다. 앱, 확장과 검색 모듈은 빌드 28이며 rhwp v0.9.3을 포함한다.

## 후보 작성 결과

[1단계](../working/task_m900_655_stage1.md)에서 #656의 엔진과 편집기를 기준으로 알한글 v0.2.10 빌드 28을 준비했다.

| 파일 | 변경 |
|---|---|
| Sources 하위 Info.plist 4개 | 앱과 확장 및 검색 모듈의 버전·빌드 일치 |
| .github/workflows/release-{publish,rehearsal,promote}.yml | 이전 공개 v0.2.9와 엔진 v0.9.3 기준으로 입력 기본값 조정 |
| README.md, docs, mydocs/release | 변경 요약과 새 노트, 이전 버전 안내, 포함 PR 분석 |
| Casks/alhangeul.rb, docs/index.html, docs/updates/index.html | [tap #11](https://github.com/postmelee/homebrew-tap/pull/11)과 공식 DMG 체크섬, Homebrew 안내 일치 |

## 검증 범위

Debug, Spotlight, 렌더링, Quick Look 및 릴리즈 노트 검사를 통과했다.

- [2단계](../working/task_m900_655_stage2.md)에서 서명·공증한 초안의 최초 설치와 같은 버전 재설치를 macOS 15 Apple Silicon·Intel VM에서 확인했다. 별도 실기기에서 앱 정보, 문서 열기, 두 형식의 Finder 미리보기와 썸네일을 확인했다.
- [3단계](../working/task_m900_655_stage3.md)에서 공개 DMG가 검증한 초안과 일치함을 확인했다. Pages와 앱캐스트 배포, macOS 15 VM의 실제 Sparkle 업데이트·자동 재실행·검색 및 확장 갱신, 공식 tap 감사·업그레이드·신규 설치를 통과했다.

## 남은 제약

이 Mac은 다운로드 오류와 전송 지연으로 Sparkle 설치를 마치지 못했다. 공개본과 해시가 같은 파일로 Homebrew 업그레이드·신규 설치를 완료했고 최종 설치본은 0.2.10(28)이다. 외장 볼륨의 검색 대기 및 소유권 차이는 [릴리즈 기록](../release/v0.2.10.md)에 위치별로 남겼다. Intel 실기기와 macOS 12 GUI는 확인하지 못했다.
