# Task M900 #655 구현계획서

[수행계획서](task_m900_655.md) · 2026-12-26

1. 이전 태그 `v0.2.9` 이후 PR의 사용자 영향과 운영 변경을 분리한다. 앱, Preview, Thumbnail, Spotlight를 모두 0.2.10(28)로 설정한다. 최신 엔진 검사와 제목 병기를 켜고 v0.9.3을 지정한다. 다운로드 안내와 릴리즈 기록을 일치시킨다. 브리지·렌더링·Studio·Debug·Release 검증 후 동일 소스를 devel과 main에 반영한다.
2. main 병합 커밋에서 태그를 발행한다. Publish로 생성한 초안의 실행 ID, 산출물 ID, 커밋, SHA-256을 First Install에 전달한다. 두 VM 결과와 이 Mac에서 검사한 DMG의 서명·공증·번들 및 설치 결과를 기록한다.
3. Promote에 같은 식별자와 검증 실행 ID를 전달한다. 공개 URL에서 해시를 다시 확인하고 Pages, Sparkle, 공식 tap 순으로 검증한다. 두 통합 브랜치에 공개 기록 및 Cask를 반영하고 이슈와 임시 브랜치를 정리한다.
