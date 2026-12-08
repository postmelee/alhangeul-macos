# Task M900 #644 Stage 1 완료 보고서

2026-12-09 · [이슈 #644](https://github.com/postmelee/alhangeul-macos/issues/644) · 브랜치 `local/task644`

## 완료 내용

1. **실패 원인 확인**
   - `rhwp Upstream Sync PR` 실행([#48047472514](https://github.com/postmelee/alhangeul-macos/actions/runs/48047472514)) 실패 로그 확인.
   - `scripts/build-rhwp-studio.mjs`가 typecheck 임시 디렉터리(`build.noindex/studio-typecheck-*`)에 `['assets', 'rhwp-shared', 'src']`만 symlink하여, `rhwp v0.9.2`에서 새로 import하는 `npm/editor/...` 모듈을 찾지 못해 `TS2307` 및 파생 `TS18046`(`PasswordSaveError`) 오류가 발생함.
2. **수정 내용**
   - `scripts/build-rhwp-studio.mjs`: 하드코딩된 디렉터리 목록 대신 `readdirSync(upstream, {withFileTypes: true})`로 `rhwp-studio`와 `.git`을 제외한 모든 업스트림 루트 항목(`npm` 포함)을 `checkRoot`에 symlink하도록 변경.
   - 향후 업스트림에 새 루트 디렉터리가 추가되어도 동일 유형의 typecheck 실패가 재발하지 않도록 함.

## 검증 결과

- 기존 Studio 어댑터 테스트 34건 전부 통과 (`node --test scripts/ci/test-studio-font-*.cjs`).
- `edwardkim/rhwp` `v0.9.2` (`c5208776a4d6c53eb228ad240a5253f79934eb19`) 소스 6종 어댑터 변환(`mode: upstream`) 통과.
- `rhwp v0.9.2` WASM 빌드(`scripts/wasm-pack-locked.sh --target web`) 완료 후 `node scripts/build-rhwp-studio.mjs --upstream-dir build.noindex/rhwp-upstream-v092` 실행: `tsc` typecheck 및 Vite production 빌드 통과 (`OK: Studio built with host font menu adapter; upstream source files unchanged`).

## 다음 단계

- Stage 2: `rhwp v0.9.2` full sync(Core pin, Rust macOS 빌드 및 lock 갱신, `RhwpCoreBuildInfo.swift`, bundled `rhwp-studio` 동기화, `render-tree` golden 갱신, `README.md` 배지 갱신).
