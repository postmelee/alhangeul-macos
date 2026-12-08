# Task M900 #645 Stage 1 완료 보고서

2026-12-09 · [이슈 #645](https://github.com/postmelee/alhangeul-macos/issues/645) · 브랜치 `local/task645`

## 완료 내용

- 4개 번들(`HostApp`, `QLExtension`, `ThumbnailExtension`, `SpotlightImporter`)의 `Info.plist`를 `0.2.9` / 빌드 `27`로 갱신.
- `.github/workflows/release-{publish,promote,rehearsal}.yml` 기본값을 `0.2.9` / 빌드 `27` / `v0.2.8` / `v0.9.2`로 갱신.
- `README.md`, `docs/`(홈·업데이트·`v0.2.9.html`·이전 버전 배너·글꼴·피드백·뉴스), `mydocs/release/v0.2.9.md`, `mydocs/release/index.md` 갱신.

## 검증 결과

- `scripts/ci/check-main-devel-content.sh origin/main origin/devel`: PASS
- `scripts/ci/update-release-version-notices.sh --updates-dir docs/updates --check`: 통과 (`v0.2.9`)
- `scripts/ci/update-rhwp-readme-badge.py --check`: 통과
- `scripts/verify-rhwp-core-build-info.sh`, `scripts/verify-rhwp-studio-assets.sh`, `node scripts/build-native-font-matcher.mjs --verify`, `scripts/check-no-appkit.sh`: 모두 통과
- `xcodegen generate`, `xcodebuild -scheme HostApp -configuration Debug build`, `scripts/verify-spotlight-importer.sh`: 통과

## 다음 단계

- `devel` PR CI 통과 및 병합 → `main` PR CI 통과 및 병합 → `v0.2.9` 태그 생성 후 Gate 4 (`Release Publish DMG` + `Release First Install`) 진행.
