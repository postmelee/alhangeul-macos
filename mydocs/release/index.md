# 릴리즈 기록 인덱스

## 목적

이 폴더는 알한글 public release의 장기 기록을 보관한다. GitHub Release 본문, Pages 릴리즈 노트, Sparkle appcast, README가 각각 다른 독자를 대상으로 하므로, 내부 검증 기록과 release decision record는 이 폴더에 모은다.

## 문서 역할

| 문서 | 역할 |
|------|------|
| `index.md` | 릴리즈 목록, 최신 public/candidate 상태, 링크 관리 기준 |
| `v<version>.md` | 릴리즈별 decision record, 변경점, 검증, provenance, handoff |

파일명은 Git tag와 같은 semantic version을 사용한다. 예: `v0.1.1.md`.

## 릴리즈 목록

| 버전 | 상태 | GitHub Release | Pages 릴리즈 노트 | 내부 기록 |
|------|------|----------------|-------------------|-----------|
| `v0.2.10` | 공개 · 양 아키텍처 설치·재설치, VM Sparkle 업데이트 및 실기기 Homebrew 확인 | [GitHub Release](https://github.com/postmelee/alhangeul-macos/releases/tag/v0.2.10) | [릴리즈 노트](https://postmelee.github.io/alhangeul-macos/updates/v0.2.10.html) | [`v0.2.10.md`](v0.2.10.md) |
| `v0.2.9` | 공개·실제 Sparkle/Homebrew 업그레이드·양 아키텍처 VM 최초 설치/재설치 확인 | [GitHub Release](https://github.com/postmelee/alhangeul-macos/releases/tag/v0.2.9) | [릴리즈 노트](https://postmelee.github.io/alhangeul-macos/updates/v0.2.9.html) | [`v0.2.9.md`](v0.2.9.md) |
| `v0.2.8` | 공개·Sparkle·Homebrew 및 실제 Mac 본문 검색 확인 | [GitHub Release](https://github.com/postmelee/alhangeul-macos/releases/tag/v0.2.8) | [릴리즈 노트](https://postmelee.github.io/alhangeul-macos/updates/v0.2.8.html) | [`v0.2.8.md`](v0.2.8.md) |
| `v0.2.7` | 공개·Sparkle 및 Homebrew 확인 | [GitHub Release](https://github.com/postmelee/alhangeul-macos/releases/tag/v0.2.7) | [릴리즈 노트](https://postmelee.github.io/alhangeul-macos/updates/v0.2.7.html) | [`v0.2.7.md`](v0.2.7.md) |
| `v0.2.6` | 릴리스 노트 생성 실패 · 미공개 태그 보존 | 미공개 | — | [`v0.2.6.md`](v0.2.6.md) |
| `v0.2.5` | 공개·실제 Sparkle/Finder 및 Homebrew 확인 | [Alhangeul v0.2.5](https://github.com/postmelee/alhangeul-macos/releases/tag/v0.2.5) | [v0.2.5](https://postmelee.github.io/alhangeul-macos/updates/v0.2.5.html) | [`v0.2.5.md`](v0.2.5.md) |
| `v0.2.4` | 공개·실제 Sparkle/문서/Finder·Homebrew 수용, 실제 Mac 검색 대체 근거 수용 | [Alhangeul v0.2.4](https://github.com/postmelee/alhangeul-macos/releases/tag/v0.2.4) | [v0.2.4](https://postmelee.github.io/alhangeul-macos/updates/v0.2.4.html) | [`v0.2.4.md`](v0.2.4.md) |
| `v0.2.3` | 공개·실제 Sparkle/글꼴/Finder·Homebrew 수용, 실제 Mac 검색 대체 근거 수용 | [Alhangeul v0.2.3](https://github.com/postmelee/alhangeul-macos/releases/tag/v0.2.3) | [v0.2.3](https://postmelee.github.io/alhangeul-macos/updates/v0.2.3.html) | [`v0.2.3.md`](v0.2.3.md) |
| `v0.2.2` | 공개·최초 설치/재설치·실제 Sparkle/GUI·Homebrew 설치/업데이트 수용 완료 | [Alhangeul v0.2.2](https://github.com/postmelee/alhangeul-macos/releases/tag/v0.2.2) | [v0.2.2](https://postmelee.github.io/alhangeul-macos/updates/v0.2.2.html) | [`v0.2.2.md`](v0.2.2.md) |
| `v0.2.1` | 미공개 후보 보존, VM 실패·실제 Mac 부분 수용 후 v0.2.2로 이관 | Draft 보존 | 미공개 후보 안내 | [`v0.2.1.md`](v0.2.1.md) |
| `v0.2.0` | 공개·Pages/Sparkle 배포 완료, 실제 업데이트 검증 완료·동일 버전 재설치 후속·Homebrew 별도 | [Alhangeul v0.2.0](https://github.com/postmelee/alhangeul-macos/releases/tag/v0.2.0) | [v0.2.0](https://postmelee.github.io/alhangeul-macos/updates/v0.2.0.html) | [`v0.2.0.md`](v0.2.0.md) |
| `v0.1.11` | 공개·Homebrew·실제 업데이트·문구 종료 정리 완료 | [Alhangeul v0.1.11 (rhwp v0.8.6)](https://github.com/postmelee/alhangeul-macos/releases/tag/v0.1.11) | [v0.1.11](https://postmelee.github.io/alhangeul-macos/updates/v0.1.11.html) | [`v0.1.11.md`](v0.1.11.md) |
| `v0.1.10` | 공개·Homebrew·문구 closeout 완료 | [Alhangeul v0.1.10 (rhwp v0.8.4)](https://github.com/postmelee/alhangeul-macos/releases/tag/v0.1.10) | [v0.1.10](https://postmelee.github.io/alhangeul-macos/updates/v0.1.10.html) | [`v0.1.10.md`](v0.1.10.md) |
| `v0.1.9` | 공개 완료 | [Alhangeul v0.1.9](https://github.com/postmelee/alhangeul-macos/releases/tag/v0.1.9) | [v0.1.9](https://postmelee.github.io/alhangeul-macos/updates/v0.1.9.html) | [`v0.1.9.md`](v0.1.9.md) |
| `v0.1.8` | 공개 완료 | [Alhangeul v0.1.8](https://github.com/postmelee/alhangeul-macos/releases/tag/v0.1.8) | [v0.1.8](https://postmelee.github.io/alhangeul-macos/updates/v0.1.8.html) | [`v0.1.8.md`](v0.1.8.md) |
| `v0.1.7` | 공개 완료 | [Alhangeul v0.1.7](https://github.com/postmelee/alhangeul-macos/releases/tag/v0.1.7) | [v0.1.7](https://postmelee.github.io/alhangeul-macos/updates/v0.1.7.html) | [`v0.1.7.md`](v0.1.7.md) |
| `v0.1.6` | 공개 완료 | [Alhangeul v0.1.6](https://github.com/postmelee/alhangeul-macos/releases/tag/v0.1.6) | [v0.1.6](https://postmelee.github.io/alhangeul-macos/updates/v0.1.6.html) | [`v0.1.6.md`](v0.1.6.md) |
| `v0.1.5` | 공개 완료 | [Alhangeul v0.1.5](https://github.com/postmelee/alhangeul-macos/releases/tag/v0.1.5) | [v0.1.5](https://postmelee.github.io/alhangeul-macos/updates/v0.1.5.html) | [`v0.1.5.md`](v0.1.5.md) |
| `v0.1.4` | 공개 완료 | [Alhangeul v0.1.4](https://github.com/postmelee/alhangeul-macos/releases/tag/v0.1.4) | [v0.1.4](https://postmelee.github.io/alhangeul-macos/updates/v0.1.4.html) | [`v0.1.4.md`](v0.1.4.md) |
| `v0.1.3` | 공개 완료 | [Alhangeul v0.1.3](https://github.com/postmelee/alhangeul-macos/releases/tag/v0.1.3) | [v0.1.3](https://postmelee.github.io/alhangeul-macos/updates/v0.1.3.html) | [`v0.1.3.md`](v0.1.3.md) |
| `v0.1.2` | 공개 완료 | [Alhangeul v0.1.2](https://github.com/postmelee/alhangeul-macos/releases/tag/v0.1.2) | [v0.1.2](https://postmelee.github.io/alhangeul-macos/updates/v0.1.2.html) | [`v0.1.2.md`](v0.1.2.md) |
| `v0.1.1` | 공개 완료 | [Alhangeul v0.1.1](https://github.com/postmelee/alhangeul-macos/releases/tag/v0.1.1) | [v0.1.1](https://postmelee.github.io/alhangeul-macos/updates/v0.1.1.html) | [`v0.1.1.md`](v0.1.1.md) |
| `v0.1.0` | 공개 완료 | [Alhangeul v0.1.0](https://github.com/postmelee/alhangeul-macos/releases/tag/v0.1.0) | [v0.1.0](https://postmelee.github.io/alhangeul-macos/updates/v0.1.0.html) | [`v0.1.0.md`](v0.1.0.md) |

## 정보 소유 기준

| 표면 | 소유 정보 |
|------|-----------|
| GitHub Release | public 배포 본문, DMG asset, checksum, 사용자 설치/검증 안내, `변경 요약`/`포함된 rhwp 변화`/`알한글 앱 변화` 구분 |
| Pages `docs/updates/` | 사용자용 짧은 릴리즈 노트와 최신 다운로드 진입점. GitHub Release body의 긴 검증 기록을 복제하지 않고 `rhwp` 변화와 앱 변화만 짧게 구분 |
| `docs/appcast.xml` | Sparkle client가 읽는 update feed |
| README | 프로젝트 소개, 현재 작업 축, 최신 공개 릴리즈 1개 요약 |
| `mydocs/release/` | 릴리즈별 내부 decision record, delta, 검증, provenance, #188/#209 handoff |
| `mydocs/tech/release_environment.md` | Team ID, signing identity 표시명, notary profile name 같은 비밀이 아닌 운영 환경 식별자 |
| `mydocs/troubleshootings/` | 실제 실패 사례, 재현 조건, 원인, 재발 방지 절차 |

일반 release policy와 버전별 release decision record는 troubleshooting으로 옮기지 않는다. Gatekeeper, notarization, Finder integration, appcast push 같은 주제라도 실제 실패와 재발 방지 절차가 명확할 때만 `troubleshootings/` 문서로 분리한다.

## 릴리즈 문서 갱신 순서

1. 직전 public release tag와 release candidate commit을 확정한다.
2. `scripts/ci/write-release-delta-checklist.sh <previous-tag> <candidate-ref> <output>`로 영향 영역 초안을 만든다.
3. 릴리즈 owner가 자동 분류의 누락과 과잉을 보정한다.
4. `v<version>.md`에 사용자 요약, delta, 연결 Issue/PR, 검증 결과, known limitations, provenance, GitHub Release/Pages/appcast 링크를 기록한다.
5. GitHub Release body의 `변경 요약`, `포함된 rhwp 변화`, `알한글 앱 변화`가 내부 delta와 provenance를 빠뜨리지 않고 사용자-facing 내용으로 보정되었는지 확인한다.
6. Pages 릴리즈 노트가 GitHub Release body의 긴 검증 기록을 복제하지 않으면서 같은 `rhwp` version, DMG filename, 설치/업데이트 안내, 알려진 한계를 사용하는지 대조한다.
7. README에는 최신 공개 릴리즈 1개만 반영한다.

## 현재 기준 링크

- GitHub Releases: https://github.com/postmelee/alhangeul-macos/releases
- 사용자용 업데이트 페이지: https://postmelee.github.io/alhangeul-macos/updates/
- Sparkle appcast: https://postmelee.github.io/alhangeul-macos/appcast.xml
- 배포 매뉴얼: [`../manual/release_distribution_guide.md`](../manual/release_distribution_guide.md)
- 릴리즈 환경 스냅샷: [`../tech/release_environment.md`](../tech/release_environment.md)
