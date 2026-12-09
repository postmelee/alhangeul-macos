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

## 실기기 추가 검증 및 잔여 범위

- **실기기 Sparkle 업데이트 및 확장 갱신**: macOS 26.5.2 (25F84) Apple Silicon에서 `v0.2.8 (26)` → `v0.2.9 (27)` Sparkle UI 실업데이트 후 실행 파일·importer SHA-256, `stapler`/`spctl`, `scripts/smoke-sparkle-extension-refresh.sh` (`Registration repair used: 0`) 통과.
- **실기기 Homebrew Cask 업그레이드·신규 설치**: `brew upgrade --cask postmelee/tap/alhangeul` (`0.2.8 → 0.2.9`) 및 일반 제거(`--zap` 미사용) 후 `brew install --cask postmelee/tap/alhangeul` 신규 설치 모두 동일한 버전/빌드(`0.2.9 / 27`), 해시, 서명, 확장 갱신 통과.
- **미실행 잔여 범위**: Intel Mac 실기기 및 최소 지원 OS(macOS 12) GUI는 검증 기기 제약으로 미실행([v0.2.9 릴리즈 기록](../release/v0.2.9.md)에 분리 기록).
