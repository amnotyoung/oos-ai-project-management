# AI로 하는 사업 실행관리⋅보고 실무

> **개발협력인재 VVS (2026년 12월 3일 오후 · 3시간 실습 워크숍)**  
> 발표: 김우영 (KOICA 인공지능전환⋅정보화팀 · `kwy@koica.go.kr`)

[![Web Slides](https://img.shields.io/badge/웹_슬라이드_바로보기-GitHub_Pages-0f766e?style=for-the-badge)](https://amnotyoung.github.io/oos-ai-project-management/slides/)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg?style=for-the-badge)](LICENSE)

## 수강생용 자료

- [강의 슬라이드 PDF 다운로드](https://raw.githubusercontent.com/amnotyoung/oos-ai-project-management/main/%EC%9D%98%EB%A2%B0%EB%B6%80%EC%84%9C_%EC%A0%9C%EC%B6%9C%EC%9A%A9/02_%EA%B0%95%EC%9D%98%EC%8A%AC%EB%9D%BC%EC%9D%B4%EB%93%9C_%EC%9D%B8%EC%87%84%EB%B0%B0%ED%8F%AC%EC%9A%A9.pdf)
- [수강생 실습 패키지 ZIP 다운로드](https://raw.githubusercontent.com/amnotyoung/oos-ai-project-management/main/%EC%88%98%EA%B0%95%EC%83%9D_%EB%B0%B0%ED%8F%AC%EC%9A%A9_%EC%8B%A4%EC%8A%B5%ED%8C%A8%ED%82%A4%EC%A7%80.zip) — 압축을 풀고 실습 폴더를 열어 시작하세요.
- [수강생 사전설치 가이드 PDF 다운로드](https://raw.githubusercontent.com/amnotyoung/oos-ai-project-management/main/%EC%9D%98%EB%A2%B0%EB%B6%80%EC%84%9C_%EC%A0%9C%EC%B6%9C%EC%9A%A9/03_%EC%88%98%EA%B0%95%EC%83%9D_%EC%82%AC%EC%A0%84%EC%84%A4%EC%B9%98_%EA%B0%80%EC%9D%B4%EB%93%9C.pdf)

---

## 바로 보기 (GitHub Pages)

- **강의 웹 슬라이드 (시연 영상·작업물 뷰어 연동):** https://amnotyoung.github.io/oos-ai-project-management/slides/
- **LLM Wiki 지식 그래프 & 탐색기 (옵시디언 없이 브라우저 탐색 · 내 `wiki/` 폴더 실시간 연결):** https://amnotyoung.github.io/oos-ai-project-management/wiki/
- **시연별 실제 작업물 뷰어 (V1~V5):** https://amnotyoung.github.io/oos-ai-project-management/sample_project/instructor_guide/시연별_작업물_뷰어.html

---

## 강의 개요

웹 기반 단발성 질의응답·문서 작성에서 나아가, **로컬 사업 폴더 기반 누적 실행관리·다중 근거 교차점검(`lint`)·HWPX 결재/보고 자동화**까지 이어지는 End-to-End 실무 파이프라인을 다룹니다.

### 5대 데이터풀 (Data Pool) & 핵심 도구

| 데이터 레이어 | 역할 | 대표 소스 | 핵심 도구 |
| :--- | :--- | :--- | :--- |
| **1. 관리 방법론·표준** | 어떻게 관리할 것인가 | PRINCE2 실행·변경관리 지침, RBM/PDM 원칙 | [`kordoc`](https://github.com/chrisryugj/kordoc) |
| **2. 기관 규정·가이드라인** | 무엇을 지켜야 하는가 | KOICA 현행 규정 149개(ALIO 동기화) | [`koica-reg-mcp`](https://github.com/amnotyoung/koica-reg-mcp) |
| **3. 기관 선례·공문 레퍼런스** | 어떤 톤·구조로 쓰는가 | `open.go.kr` KOICA 공개 원문 결재문·붙임 | Aside 브라우저 + `kordoc` |
| **4. 사업 기준선 문서** | 무엇을 약속했는가 | 집행계획안, 사업계획변경 검토, 점검보고 | `kordoc` (HWP/HWPX/PDF → MD) |
| **5. 현장·미팅 기록** | 지금 무슨 일이 벌어지는가 | 주간회의·현지 파트너 협의·출장 면담 | Tiro (실시간 STT·요약 → MD) |

### End-to-End 워크플로우

```text
5대 원천 수집 (Aside · kordoc · koica-reg-mcp · Tiro)
  └─▶ raw/ (불변 원본 적재)
        └─▶ wiki/ (LLM Wiki 지속 컴파일 · 웹 지식 그래프 · 교차 lint)
              └─▶ outputs/ (근거 기반 결재본문 · 붙임 상세보고서 HWPX 생성·검증)
```

---

## 저장소 구성

| 경로 | 설명 |
| :--- | :--- |
| [`slides/`](slides/index.html) | 인터랙티브 HTML 강의 슬라이드, 스타일시트 및 V1~V5 시연 영상 |
| [`wiki/`](wiki/index.html) | 옵시디언 설치 없이 쓰는 웹 LLM Wiki 지식 그래프 & 탐색기 (로컬 `wiki/` 폴더 실시간 연결·자동 갱신 지원) |
| [`01_강의계획서_및_상세교안.md`](01_강의계획서_및_상세교안.md) | 3시간(180분) 상세 교안, 학습 목표 및 모듈별 진행 구성 |
| [`02_수강생_사전설치_가이드.md`](02_수강생_사전설치_가이드.md) | AI 에이전트(Claude Code · Codex · Antigravity · 웹 AI)용 자동 환경 세팅 지침 |
| [`03_슬라이드_구성안.md`](03_슬라이드_구성안.md) | 슬라이드별 기획·메시지·시각화 구성안 |
| [`04_시연_영상_제작계획.md`](04_시연_영상_제작계획.md) | 시연 영상(V1~V5) 시나리오 및 제작 계획 |
| [`sample_project/`](sample_project/README.md) | 강의 시연과 실습 결과 비교에 쓰는 예제 프로젝트. 완성된 위키·보고서와 작업물 뷰어 포함 |
| [`수강생_배포용_실습패키지.zip`](수강생_배포용_실습패키지.zip) | 수강생 실습 시작용 압축 패키지 (`AGENTS.md`, `raw/` 6건, `incoming_for_step2/`, 사전설치 가이드) |
| [`의뢰부서_제출용/`](의뢰부서_제출용/) | 단일 HTML 슬라이드(영상 내장), 인쇄용 PDF 슬라이드, 사전설치 가이드(PDF/MD), 실습패키지 ZIP |

---

## 배포 및 유의사항

- **비공개 스킬 제외 안내:** 강의 중 별도 배포되는 `05_koica-approval-draft_스킬.zip`은 외부 공개 저장소 재배포 금지 항목이므로 본 공개 저장소에서 제외되었습니다. 수강생에게는 별도 교육 채널을 통해 배포됩니다.
- **실습 데이터 출처:** `sample_project/raw/` 내 사업 개요(IATI `KR-GOV-051-2025010100151`), KOICA 현행 규정 조문(ALIO), 공개 결재 HWP 3건은 모두 공개 자료이며, 현장협의 회의록(`2026-12-03_현장협의_Tiro요약.md`)은 교차 점검(`lint`) 시연을 위해 구성된 실습용 시뮬레이션 문서입니다.
- **규정 검증 안내:** `koica-reg-mcp`는 비공식 참조 도구이며, 최종 공문·결재 작성 시에는 ALIO 공식 원문을 확인해야 합니다.

---

## 라이선스

본 저장소의 코드 및 강의자료는 [MIT License](LICENSE)를 따릅니다. (`Copyright (c) 2026 김우영 (Wooyoung Kim)`)  
단, `sample_project/raw/` 등에 포함된 외부 공개 데이터(IATI, ALIO 현행 규정, `open.go.kr` 공개 원문)는 각 원출처의 이용 조건을 따릅니다.
