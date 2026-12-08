# Task M900 #644 Stage 2 완료 보고서

2026-12-09 · [이슈 #644](https://github.com/postmelee/alhangeul-macos/issues/644) · 브랜치 `local/task644`

## 완료 내용

1. **Core / RustBridge 동기화**
   - `edwardkim/rhwp` `v0.9.2` (`c5208776a4d6c53eb228ad240a5253f79934eb19`)로 `RustBridge/Cargo.toml`, `RustBridge/Cargo.lock`, `rhwp-core.lock` 갱신.
   - `./scripts/build-rust-macos.sh --update-lock` 실행 완료 (`Frameworks/generated_rhwp.h` SHA256 동일 `45c5145b8e26801e699ed5668a69c9a6cc44d0989a3d62477fb8147211f908e6`, FFI 심볼 21개 변동 없음).
   - `Sources/RhwpCoreBridge/RhwpCoreBuildInfo.swift` 갱신 및 검증 완료.
2. **Bundled `rhwp-studio` 동기화**
   - `v0.9.2` WASM(`scripts/wasm-pack-locked.sh --target web`) 및 Studio(`node scripts/build-rhwp-studio.mjs --upstream-dir build.noindex/rhwp-upstream-v092`) 빌드 완료.
   - `./scripts/sync-rhwp-studio.sh` 및 `./scripts/verify-rhwp-studio-assets.sh --upstream-dir ... --tag v0.9.2 --commit c5208776a4d6c53eb228ad240a5253f79934eb19` strict 검증 통과.
3. **Golden 및 README 배지 갱신**
   - `scripts/ci/fixtures/render-tree/request-page0.json` producer golden 갱신 및 Swift decoder 계약 검증 통과 (`TextRun=110, Table=4, TextLine=66`).
   - `README.md`의 `bundled rhwp` 배지를 `v0.9.2`로 갱신 및 `--check` 통과.

## 검증 결과

- `./scripts/build-rust-macos.sh --verify-portable`: 통과
- `./scripts/verify-rhwp-core-build-info.sh`: 통과
- `./scripts/ci/test-rhwp-core-build-info.sh`: 통과
- `./scripts/verify-rhwp-studio-assets.sh`: resource-only 및 strict(`--upstream-dir`) 모두 통과
- `./scripts/verify-render-tree-golden.sh` & `scripts/ci/test-render-tree-golden.py`: 21/21 통과
- `scripts/ci/update-rhwp-readme-badge.py --check`: 통과
- `./scripts/check-no-appkit.sh`: 통과
- `xcodegen generate` & `xcodebuild ... -scheme HostApp -configuration Debug ... build`: `BUILD SUCCEEDED`
- `./scripts/validate-stage3-render.sh`: `KTX.hwp`, `request.hwp`, `exam_kor.hwp` 3종 모두 `OK`
