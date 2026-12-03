# UNBELIEVABLE — 업데이트 코드 번들

이 번들에는 대화에서 함께 고도화한 **UNBELIEVABLE** 웹 앱 전체 코드가 포함되어 있습니다.

## 포함 파일
- `unbelievable.html` — 별도 빌드나 서버 없이 바로 실행·배포 가능한 단일 웹 앱 파일 (GitHub Pages / Vercel 정적 배포 가능)
- `supabase_schema.sql` — Supabase SQL Editor에서 실행할 `content_classification_feedback` 테이블 및 RLS 정책

## 오늘 반영된 주요 기능
1. **유튜브 ID 카드 (사원증) PNG 저장**: 가로형(`1280×820`) 카드에 캐릭터 이미지, `이력서(겉) vs 실제 발령`, 3축 스펙, 최애 채널 TOP 3, 개인 리뷰, 환상/최악 궁합 부서·직급 포함
2. **데이터 기반 개인 인물평 (`WHO YOU REALLY ARE`)**: 주력 취향, 최애 채널, 검색어, 토끼굴 표류 지수, 피크 타임을 종합한 1줄 정의 및 3단 단서(`CLUE 01~03`)
3. **취향 카테고리 반영 캐릭터 칭호 & 스티커**: 스포츠·IT·공부·인문·예능 등 주력 취향을 캐릭터 칭호, 아바타 스티커, 한줄평, ID 카드 PNG에 자동 반영
4. **Takeout 대용량 HTML 파싱 보강**: `시청 기록.html`(수백 MB) / `검색 기록.html` 타임스탬프 추출, Google 광고·더미 링크(`여기` 등) 제외, `구독정보.csv` 연동, 65초 이하 연속 시청 쇼츠 추론
5. **정확도 3단계 보완**:
   - 1단계: 채널 단위 주제 전파
   - 2단계: YouTube Data API v3 `topicDetails` 자동 보강
   - 3단계: `TOP CHANNELS` 1클릭 카테고리 보정 (`localStorage` + Supabase 실시간 동기화)
