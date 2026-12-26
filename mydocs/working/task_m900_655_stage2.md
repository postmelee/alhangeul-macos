# Task M900 #655 Stage 2 완료 보고서

2026-12-26~27 · [배포 기록](../release/v0.2.10.md)

## 소스와 서명

- 로컬 Release 패키지 및 렌더 트리 검증 통과. [devel #657](https://github.com/postmelee/alhangeul-macos/pull/657)과 [main #658](https://github.com/postmelee/alhangeul-macos/pull/658)의 CI와 내용 일치를 확인하고 main 커밋 `94ecca8703de644a588eae2bcda8900fd2c1f3d2`에 태그를 고정했다.
- [서명·공증](https://github.com/postmelee/alhangeul-macos/actions/runs/51945757606) 산출물 `17914378843`과 초안 DMG의 SHA-256은 `8dd9dcb03b39c42be4c617b44138d75e7ab69cf2b82e8f9ca8a05fd5445e136f`이다. 348,663,894바이트다.
- 디스크 무결성, 앱·DMG 공증 티켓과 Gatekeeper, 코드 서명, Legal 원본 일치, 네 번들 버전 0.2.10(28) 및 arm64·x86_64, Spotlight 추출 검사 통과.

## 설치 검증

[macOS 15 양 아키텍처 VM](https://github.com/postmelee/alhangeul-macos/actions/runs/51967304938)에서 최초 설치와 같은 DMG 재설치가 모두 통과했다.

macOS 26.5.2 Apple Silicon에서 기존 공개판을 보관한 후 앱을 Applications로 복사하고 DMG를 꺼냈다. 첫 실행과 정보 화면의 버전·엔진, HWP와 HWPX 문서 열기, Finder 아이콘 썸네일과 두 문서의 Quick Look을 직접 확인했다. 수동 등록 없이 두 확장 경로와 썸네일 검사도 통과했다.

12월 27일 00:47:54 실행 후 소유권이 켜진 APFS 시험 이미지에서 초기에는 TXT까지 미검색이었다. 01:02:52에 영문 3건, 한글 2건, TXT 1건을 확인했고 종료 후에도 유지됐다. 관찰 사이에 기기 대기가 있어 14분 58초는 최초 성공 관찰까지의 경과 시간이다. 소유권을 무시하는 외장 볼륨의 작업 폴더에서는 TXT도 검색되지 않았다. 두 위치의 결과를 분리했다. 휴지통의 옛 앱 경로가 등록 사전 검사에 남았지만 활성 구형 공급자는 없었다. 사용자의 휴지통은 변경하지 않았다.

검사 후 기존 v0.2.9 앱을 원래 위치에 복원하고 실행 파일 해시와 서명을 확인했다.
