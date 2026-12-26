# Task M900 #654 4단계 완료 보고

## 목적
[PR #656 첫 검증](https://github.com/postmelee/alhangeul-macos/actions/runs/51919530118)에서 기본 3문서는 통과했으나 Quick Look 차트 검사가 chart selection에서 실패했다. 고정된 코어가 생성한 실제 트리에서 테두리의 shape-rendering 속성을 확인했다.

## 산출물과 범위
HwpPageImageRenderer.swift에서 직사각형과 hwp-chart-axis 클래스의 선에 한해 crispEdges 값을 수용한다. 공식 차트 모듈의 두 사용처와 대조했다. quicklook_raw_svg_regression.swift에서 정상 테두리와 축, 허용하지 않는 값과 일반 선, 외부 참조 거부를 검사한다.

## 검증
최종 변경으로 test-quicklook-raw-svg.sh 전체를 다시 실행했다. 공급 실패·취소 및 9쪽 PDF 선택 검사와 기존 정책 검사가 통과했다. 녹색 픽셀은 기본 렌더링 0개에서 자동 선택 25,701개로 바뀌었다. 독립 PDF와 출력 모두 막대 6개, 면적 비율 1.0055였고 제목·축·범례 영역 누락이 없었다.

## 한계 및 후속
영역 대조는 모든 글자의 픽셀 일치를 뜻하지 않는다. 일괄 승인에 따라 수정한 PR에서 전체 CI를 다시 확인한다.
