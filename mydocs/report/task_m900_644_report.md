# Task M900 #644 최종 결과 보고서

2026-12-09 · [이슈 #644](https://github.com/postmelee/alhangeul-macos/issues/644) · 대상 `devel` · 브랜치 `local/task644`

## 요약

1. `rhwp Upstream Sync PR` 워크플로우가 `edwardkim/rhwp` `v0.9.2` 동기화 중 `Build upstream rhwp-studio assets` 단계에서 실패하던 원인을 해결했다.
2. 수정된 빌드 파이프라인으로 `edwardkim/rhwp` **`v0.9.2`** (`c5208776a4d6c53eb228ad240a5253f79934eb19`) full sync(Core, RustBridge, `RhwpCoreBuildInfo`, bundled `rhwp-studio`, `render-tree` golden, `README.md` 배지)를 반영하고 전체 검증을 통과했다.

## 원인 및 수정

- **원인**: `scripts/build-rhwp-studio.mjs`가 typecheck 임시 디렉터리(`build.noindex/studio-typecheck-*`)에 `['assets', 'rhwp-shared', 'src']`만 symlink하여, `rhwp v0.9.2`의 `rhwp-studio/src/embed/*.ts`와 `rhwp-studio/src/main.ts`가 import하는 상위 `npm/editor/...` 모듈을 찾지 못해 `TS2307` 및 파생 `TS18046` 오류로 `tsc`가 실패했다.
- **수정**: `scripts/build-rhwp-studio.mjs`에서 `readdirSync(upstream, {withFileTypes: true})`를 사용해 `rhwp-studio`와 `.git`을 제외한 모든 업스트림 루트 항목을 `checkRoot`에 symlink하도록 변경해 `npm`을 포함한 향후 신규 루트 디렉터리에도 자동 대응하도록 개선했다.

## Provenance 요약

| 항목 | 기준 |
|------|------|
| `rhwp` release tag | `v0.9.2` |
| `rhwp` resolved commit | `c5208776a4d6c53eb228ad240a5253f79934eb19` |
| `rhwp_enabled_features` | `native-skia` |
| `Frameworks/generated_rhwp.h` SHA256 | `45c5145b8e26801e699ed5668a69c9a6cc44d0989a3d62477fb8147211f908e6` (ABI 변경 없음) |
| `Frameworks/universal/librhwp.a` SHA256 | `3f56620d90ff60ffba5765df67102d0f3c6b5884fdf0e81512e716af4c262374` (`402512128` bytes) |
| bundled `rhwp-studio` | `v0.9.2` (`c5208776a4d6c53eb228ad240a5253f79934eb19`) · strict verifier 통과 |

## 검증 결과

| 검증 항목 | 결과 |
|-----------|------|
| `node --test scripts/ci/test-studio-font-*.cjs` | 통과 (34/34) |
| `node scripts/build-rhwp-studio.mjs --upstream-dir build.noindex/rhwp-upstream-v092` | 통과 (`tsc` + Vite build) |
| `./scripts/verify-rhwp-studio-assets.sh --upstream-dir ... --tag v0.9.2 --commit c5208776...` | 통과 |
| `node scripts/build-native-font-matcher.mjs --verify --upstream-dir ...` | 통과 (10 pinned modules) |
| `./scripts/build-rust-macos.sh --verify-portable` | 통과 |
| `./scripts/verify-rhwp-core-build-info.sh` & `./scripts/ci/test-rhwp-core-build-info.sh` | 통과 |
| `./scripts/verify-render-tree-golden.sh` & `scripts/ci/test-render-tree-golden.py` | 통과 (21/21) |
| `scripts/ci/update-rhwp-readme-badge.py --check` | 통과 |
| `./scripts/check-no-appkit.sh` | 통과 |
| `xcodegen generate` + `xcodebuild -scheme HostApp -configuration Debug build` | 통과 (`BUILD SUCCEEDED`) |
| `scripts/verify-spotlight-importer.sh` & `bash scripts/test-studio-output.sh` | 통과 (83/83 tests) |
| `./scripts/validate-stage3-render.sh` | 통과 (`KTX.hwp`, `request.hwp`, `exam_kor.hwp`) |

## 후속 작업

- 이 PR이 `devel`에 병합되면 [이슈 #645](https://github.com/postmelee/alhangeul-macos/issues/645)에서 `public_release_runbook.md` 절차에 따라 알한글 `v0.2.9` 공개 릴리즈를 진행한다.
