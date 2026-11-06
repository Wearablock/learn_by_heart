# Learn by Heart — 정밀 점검 이슈 (2026-11-07 · apps/APP-AUDIT.md 한 칸)

손 1.1.1+4 · iOS 스토어 1.1.1(10-25) · **Android 스토어 1.0.0 (1)** · 캡처 `hub/h662/episodes/apps-audit/material/lbh-1107/`

| # | 크기 | 어디 | 무엇 | 묶음 |
|---|---|---|---|---|
| 1 | 🔴 | Android | 16KB 페이지 — `isar_flutter_libs 3.1.0` 의 libisar.so 가 4KB 정렬(align 2**12) → `isar_community 3.4.1`(같은 Isar 3 형식) · 기존 데이터 이어지는지 시험 | 1.1.2 |
| 2 | 🔴 | Android | Billing 8 — `in_app_purchase_android 0.4.0+10` → 0.5.0 | 1.1.2 |
| 3 | 🔴 | iOS | ATT 없음 — app_tracking_transparency + NSUserTrackingUsageDescription · MobileAds 초기화 전에 묻기 | 1.1.2 |
| 4 | 🔴 | Android | Play 프로덕션이 1.0.0(1) — 1.1.x(4.3 대응 · Remove Ads 고침)가 Android 에 한 번도 안 나감 | 1.1.2 |
| 5 | 🟡 | iOS | 최소 iOS 13.0 → 15.0 (ITMS-90068) | 1.1.2 |
| 6 | 🟡 | iOS 광고 | SKAdNetworkItems 1개뿐(Google 권장 목록 약 50) → 맞춤 광고 귀속 · eCPM | 1.1.2 |
| 7 | 🟡 | 학습 | 학습 화면을 열자마자 음성 인식 권한 창 — 마이크를 누를 때 묻기 | 1.1.2 |
| 8 | 🔵 | 카드 | + 버튼이 4번째 카드 휴지통을 덮음(목록 아래 여백 없음) | 1.1.2 |
| 9 | 🔵 | 홈 · 통계 | 0장 공부했는데 «0% Accuracy» → «—» | 1.1.2 |
| 10 | 🔵 | 습관 | 알림 · 리마인더가 아예 없음(다시 오게 하는 장치 0) | 1.2 후보 |
| 11 | 🔵 | 첫 실행 | 예시 카드 5장이 프·독·일·한·영 섞임(기기 언어와 상관없이) — 의도인지 🙋 | 보류 |
| 12 | 🔵 | 스토어 | 지원 URL = wearablock.com 첫 화면(지원 페이지 아님) · 스크린샷 4장 · 평점 0 | 스토어 칸 |
| 13 | 🔵 | 코드 | 미커밋 11 = 1.1.1 출시 때 남은 것(Info.plist 정렬 · AppDelegate 새 엔진 등록 · fastlane changelogs) → 커밋 · Runner.ipa · dSYM 은 .gitignore | 1.1.2 |

✅ 괜찮은 것 — 온보딩 3장 · 홈 · 카드 · 통계 · 설정 · 채점(유사도) · 전면 광고는 한 판 끝에만 · 배너 하단 · 테스트 기기 인식(Test mode) · Remove Ads $3.99 · Restore
