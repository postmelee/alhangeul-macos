# Task M900 #655 Stage 3 완료 보고서

2026-12-27 · [공개 기록과 검증 근거](../release/v0.2.10.md)

## 공개 및 후속 작업

1. 초안 릴리스의 DMG를 재생성하지 않고 공개했다. 공개 URL에서 인증 없이 받은 파일을 새 macOS 환경에서 검증했다. Pages 홈·목록·이전 안내·새 노트와 Sparkle 빌드 28의 URL·크기·서명을 확인했다.
2. [실제 Sparkle 업데이트](https://github.com/postmelee/alhangeul-macos/actions/runs/51986050377)에서 이전 앱이 새 빌드로 바뀌고 재실행됐다. 기존·신규 문서 본문 검색과 종료 후 검색, 두 확장 자동 갱신을 확인했다.
3. [tap #11](https://github.com/postmelee/homebrew-tap/pull/11)을 병합하고 공개 tap에서 설치·감사·업그레이드를 검증했다. 앱 저장소의 Cask, Pages 두 페이지, GitHub Release 설치 안내를 갱신했다. 릴리스와 두 자산의 ID 및 해시가 유지됐다.

## 예외와 정리

실기기에서는 네트워크 오류로 Sparkle 다운로드를 마치지 못했다. 실제 Sparkle 설치 검사는 별도 macOS 15 VM에서 수행했다. 이 Mac은 동일한 서명본으로 Homebrew 업그레이드와 신규 설치를 거쳐 0.2.10(28)로 유지했다. 독립 검사용 임시 브랜치는 정리했고 검증 워크플로를 통합 브랜치에 포함하지 않았다.
