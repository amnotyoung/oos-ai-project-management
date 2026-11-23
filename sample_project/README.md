# 실습·시연 프로젝트: KOICA 베트남 메콩델타 녹색순환경제 지원 프로그램

> **강의 슬라이드 도식(`raw/` → `wiki/` → `outputs/`)과 1:1 일치하는 통합 프로젝트 저장소**
> - **실제 공개 자료 (`raw/`):** 한국 ODA 지도(IATI `KR-GOV-051-2025010100151`, USD 20M) + ALIO 현행 KOICA 규정(`koica-reg-mcp` 실조회·`verify_citation` 검증) + 실제 공개 KOICA HWP 3건
> - **공개 방법론 (`raw/`):** PRINCE2 7판 실행·변경관리 핵심 지침 요약
> - **실습용 시뮬레이션 보충:** 비공개인 현장협의 회의록(`2026-12-03_현장협의_Tiro요약.md`)만 `lint` 교차 점검 시연을 위해 구성

## 폴더 구성 (슬라이드 S14·`AGENTS.md`와 완전 일치)

```text
sample_project/
├── AGENTS.md                                                    # LLM Wiki 운영 스키마
├── raw/                                                         # [불변 원본 — 형식 무관 플랫 적재]
│   ├── 01_KOICA_공개사업개요_베트남_메콩델타_녹색순환경제.md        # [실제 공개] IATI KR-GOV-051-2025010100151
│   ├── 02_KOICA_현행규정_실행변경관리_핵심조문.md                  # [실제 공개] ALIO 현행 규정 3종
│   ├── 03_PRINCE2_실행변경관리_핵심지침.md                        # [방법론] 허용오차·예외보고 기준
│   ├── 20250509_동남아시아1팀_사업계획변경_검토.hwp                # [실제 공개 HWP] 협아일-1780 (137 KB)
│   ├── 20250709_베트남_메콩델타_녹색순환경제_집행계획안.hwp         # [실제 공개 HWP] 동 사업 집행계획안 (340 KB)
│   ├── 20251222_베트남_국별협력사업_추진현황_점검보고.hwp          # [실제 공개 HWP] 협아일-5498 (81 KB)
│   └── 2026-12-03_현장협의_Tiro요약.md                           # [V4 투입본] 4대 lint 함정 포함 회의록
├── wiki/                                                        # [컴파일 지식층 — 실제 Obsidian 볼트]
│   ├── .obsidian/graph.json                                     # 프로젝터 최적화 그래프 프리셋
│   ├── index.md · log.md                                        # 위키 허브 · 누적 이력
│   ├── project-overview.md · wbs-schedule.md · budget.md        # 기준선·일정·예산
│   ├── risks-issues.md · decisions.md · stakeholders.md         # 리스크·의사결정·이해관계자
│   ├── action-items.md · lint-report-2026-12-03.md              # 미결 과제 · 교차 lint 보고서
│   └── sources/ (4편)                                           # 원천 HWP·규정 요약 노드
├── outputs/                                                     # [query·검증·보고 실제 산출물]
│   ├── v1_kordoc_parsed/                                        # V1: HWP 3건 kordoc 파싱 MD 실물 (475줄)
│   ├── v2_koica_reg_mcp/                                        # V2: search_regulation·verify_citation 실제 JSON
│   ├── 결재본문.hwpx · 결재본문.md · 결재본문.validation.json    # V5: @rhwp/core 실제 HWPX 및 재열기 검증
│   ├── 결재본문.preview/ (page-1.svg, page-2.svg)               # V5: 결재본문 쪽 미리보기
│   ├── 붙임_상세보고서.hwpx · 붙임_상세보고서.json · .validation.json
│   └── 붙임_상세보고서.preview/ (page-1.svg, page-2.svg)         # V5: 붙임 보고서 쪽 미리보기
├── incoming_for_step2/                                          # [수강생 배포용 백업] Tiro 회의록 원본
└── instructor_guide/                                            # [강사 전용 — 수강생 배포 시 제외]
    ├── 시연별_작업물_뷰어.html                                    # V1~V5 실제 작업물 통합 브라우저 뷰어
    ├── V1_HWP원문_한글로열기.command                              # Finder 원클릭: raw/ HWP 열기
    ├── V3_Obsidian_wiki볼트열기.command                           # Finder 원클릭: sample_project/wiki Obsidian 열기
    ├── V5_결재본문_한글로열기.command                              # Finder 원클릭: outputs/ HWPX 2종 한컴 한글 열기
    └── 강사_2분_현장협의_구두브리핑_대본.md
```

## 시연 영상(V1~V5) 직후 실제 작업물 시연 동선

> **빠른 전환:** 슬라이드 영상 모달 우측 상단의 **`실제 작업물 보기 ↗`** 버튼을 클릭하면 `instructor_guide/시연별_작업물_뷰어.html`의 해당 시연 탭(`#v1`~`#v5`)이 새 탭으로 바로 열립니다.

| 시연 | 슬라이드 | 직후 보여줄 실제 작업물 | 네이티브 앱 실행 (선택) |
| :---: | :---: | :--- | :--- |
| **V1** | S08 | `raw/` 실제 KOICA HWP 3건 ↔ `outputs/v1_kordoc_parsed/` 파싱 MD 475줄 | `V1_HWP원문_한글로열기.command` |
| **V2** | S11 | `outputs/v2_koica_reg_mcp/` 실제 MCP 검색·`verify_citation` JSON (5건 `ok`, 허위 `제99조` `not_found` 차단) | 뷰어 `#v2` 탭 |
| **V3** | S16 | `sample_project/wiki/` 14개 노트·102개 링크 Obsidian 그래프 뷰(`Cmd+G`) | `V3_Obsidian_wiki볼트열기.command` |
| **V4** | S17 | `raw/2026-12-03_현장협의_Tiro요약.md` ↔ `wiki/lint-report-2026-12-03.md` 4대 이슈 교차 대조 | Obsidian에서 `lint-report-2026-12-03` 클릭 또는 뷰어 `#v4` 탭 |
| **V5** | S21 | `outputs/결재본문.hwpx` · `붙임_상세보고서.hwpx` + `.validation.json` + `.preview/` 4쪽 | `V5_결재본문_한글로열기.command` (Hancom Office HWP) |

> **수강생 배포 시:** `sample_project/`에서 `wiki/`, `outputs/`, `instructor_guide/` 및 `raw/2026-12-03_현장협의_Tiro요약.md`를 제외하고 `AGENTS.md` + `raw/`(6건) + `incoming_for_step2/`만 압축 배포하면 실습 시작 상태가 됩니다.
