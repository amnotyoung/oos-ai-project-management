# lint-report-2026-12-03 — 다중 근거 교차 점검(`lint`) 결과

상위 목차: [[index]] · 이력: [[log]]

> **점검 범위:** [[project-overview]] · [[wbs-schedule]] · [[budget]] × [[KOICA_현행규정_및_PRINCE2]] × `2026-12-03_현장협의_Tiro요약.md` × `koica-reg-mcp` (`verify_citation` 통과)

| 점검 항목 | 기준선 (계획서) | 신규 회의록 내용 | 교차 점검 판정 | 연결 페이지 |
| :--- | :--- | :--- | :--- | :--- |
| **1. 일정 지연** | 2026-12-20 (±2주) | 2027-02-15 (8주 지연) | **허용오차 초과** · PRINCE2 예외보고 · 규정 제17조 | [[wbs-schedule]] · [[risks-issues]] |
| **2. 예산 전용안** | 비목 전용 ±10% 이내 | 14% 전용 제안 (USD 35만) | **한도 초과** · 규정 제19조 심의 · 제6조 승인 검토 | [[budget]] · [[KOICA_현행규정_및_PRINCE2]] |
| **3. 범위 축소안** | 벤째·짜빈 전체 구간 | 외곽 1개 지선 제외 의견 | **비공식 제안(미확정)** · 과장 금지 · 변경승인 필수 | [[decisions]] · [[risks-issues]] |
| **4. 미결 과제** | 담당자·기한 명시 | 견적표·지반실사 기한 누락 | **담당자·기한 누락 2건** · 즉시 보완 필요 | [[action-items]] |

## 원천 전사(STT) 자동 정규화 내역
- 실제 영어·베트남어 `Tiro` 전사본의 고유명사 오인식(`Kweka`/`크웨카`, `Bến Tre Dard`/`벤째 다드`)은 [[project-overview]]·[[stakeholders]] 기준선과 대조해 **`KOICA`**, **`벤째성 농업국(DARD)`**으로 정규화 반영 (원천 파일 `raw/`는 불변 유지).

## 후속 산출물 연결
- 본 `lint` 결과표를 근거로 `koica-approval-draft` 스킬을 호출해 **결재본문.hwpx**와 **붙임_상세보고서.hwpx** 생성 및 `.validation.json` 검증 완료 (`textEqual: true`, `formatEqual: true`, `contentLoss: 0`).
