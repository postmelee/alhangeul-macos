# Task M900 #645 최종 결과 보고서

2026-12-09 · [이슈 #645](https://github.com/postmelee/alhangeul-macos/issues/645) · 릴리즈 `v0.2.9` (빌드 `27`)

## 요약

`rhwp v0.9.2` (`c5208776a4d6c53eb228ad240a5253f79934eb19`)가 반영된 알한글 **`v0.2.9` (빌드 27)**을 [`mydocs/manual/public_release_runbook.md`](../manual/public_release_runbook.md) 절차에 따라 서명·공증, 양 아키텍처 VM 최초 설치·재설치 검증, 공개 승격, GitHub Pages/Sparkle appcast 배포 및 Homebrew tap 반영까지 완료했다.

## 릴리즈 식별 정보

| 항목 | 값 |
|------|----|
| 버전 / 빌드 | `0.2.9` / `27` |
| 태그 / 커밋 | `v0.2.9` / `e56389d7bae2b908f2bae90fcb79c9e108f64b3b` |
| 포함 `rhwp` | `v0.9.2` (`c5208776a4d6c53eb228ad240a5253f79934eb19`) |
| 공개 DMG | `alhangeul-macos-0.2.9.dmg` (`350,679,200` bytes) |
| SHA-256 | `b3fdf002463fa2f95495e764a458a05f8f79f88377003bcdaa21d1fc7c6187e5` |
| GitHub Release | [Alhangeul v0.2.9 (rhwp v0.9.2)](https://github.com/postmelee/alhangeul-macos/releases/tag/v0.2.9) |
| Pages 릴리즈 노트 | https://postmelee.github.io/alhangeul-macos/updates/v0.2.9.html |
| Sparkle appcast | https://postmelee.github.io/alhangeul-macos/appcast.xml (`0.2.9` / `27` / EdDSA 서명 확인) |
| Homebrew tap | [postmelee/homebrew-tap#9](https://github.com/postmelee/homebrew-tap/pull/9) (`brew style` / `brew audit` 통과) |

## 실행 워크플로우 및 PR 이력

- **선행 동기화 PR**: [#646](https://github.com/postmelee/alhangeul-macos/pull/646) (`rhwp v0.9.2` 자동 동기화 수정 및 full sync)
- **릴리즈 준비 PR**: [#647](https://github.com/postmelee/alhangeul-macos/pull/647) (`devel`), [#648](https://github.com/postmelee/alhangeul-macos/pull/648) (`main`)
- **Gate 4 서명·공증 Draft DMG**: [Release Publish DMG #48191258253](https://github.com/postmelee/alhangeul-macos/actions/runs/48191258253) (artifact ID `16237107836`)
- **Gate 4 양 아키텍처 VM 검증**: [Release first install validation #48211042794](https://github.com/postmelee/alhangeul-macos/actions/runs/48211042794) (`macos-15`·`macos-15-intel` 및 verdict 모두 통과)
- **Gate 5 공개 승격 및 Pages/Sparkle 배포**: [Release Promote Verified DMG #48215669876](https://github.com/postmelee/alhangeul-macos/actions/runs/48215669876) (`promote`·`deploy-pages` 통과)
- **Gate 6 공개 DMG 대조**: 인증 없는 공개 URL 직접 다운로드 SHA-256 일치 확인
- **Gate 9 Homebrew Cask**: [postmelee/homebrew-tap#9](https://github.com/postmelee/homebrew-tap/pull/9) 병합 및 `brew style` / `brew audit` 통과

## 미실행 수동 확인 범위

- 실제 Mac GUI 문서 열기 및 Finder Quick Look·썸네일 육안 확인, 기존 `v0.2.8`에서의 Sparkle UI 실업데이트, `brew install`/`brew upgrade` 실기기 교체, Intel Mac 실기기 및 macOS 12 GUI는 자동 릴리즈 흐름에서 미실행으로 [v0.2.9 릴리즈 기록](../release/v0.2.9.md)에 분리 기록함.
