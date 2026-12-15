MoveSmart by JB - GitHub Pages 배포 안내

1. GitHub에서 movesmart_byjb 이름의 PUBLIC 저장소를 만듭니다.
2. index.html을 저장소 최상위에 업로드합니다.
3. Settings > Pages > Build and deployment > Deploy from a branch > main / (root) > Save.
4. 주소 형식: https://YOUR_GITHUB_USERNAME.github.io/movesmart_byjb/
   (GitHub 사용자 이름을 알아야 정확한 주소가 결정됩니다.)

[공유 후기 활성화]
5. https://supabase.com/ 에서 프로젝트를 생성합니다.
6. SQL Editor에서 supabase_setup.sql을 실행합니다.
7. Project Settings 또는 Connect에서 Project URL과 publishable/anon key를 확인합니다.
8. index.html 맨 아래 스크립트의 SUPABASE_URL, SUPABASE_PUBLIC_KEY에 값을 입력합니다.
9. index.html을 GitHub에 다시 업로드합니다.
10. 다른 브라우저나 휴대폰에서 동일 경로 후기가 공유되는지 시험합니다.

중요:
- service_role/secret 키를 HTML에 절대 넣지 마세요. 공개 publishable/anon 키만 사용합니다.
- 공용 DB 설정 전에는 길찾기만 작동하고 후기 등록은 비활성화됩니다.
- 익명 작성은 도배, 사칭, 명예훼손 위험이 있습니다. 정식 공개 전에 CAPTCHA, IP 기반 서버측 속도제한, 신고 기능, 운영정책 및 개인정보 처리방침을 준비하세요.
- SQL의 기본 공개 정책은 별도 심사 없이 게시됩니다. 운영자는 Supabase Table Editor에서 status=hidden으로 숨길 수 있습니다.
- 후기 기준은 출발지+목적지+이동수단입니다. 표기 차이(예: 판교역 vs 판교역 1번출구)는 다른 경로로 취급합니다.
- GitHub Pages는 정적 호스팅입니다. 사이트를 실제 배포하려면 GitHub 계정 접근이 필요합니다.

[새 기능] 이동 꿀팁은 선택 항목이며 최대 200자입니다. 후기 아래 별도 강조 영역에 표시됩니다. 기존 Supabase 테이블을 사용 중이라면 변경된 supabase_setup.sql을 다시 실행해 컬럼 및 권한을 갱신하세요.

[방문객 탭] index.html과 visit_guide.svg를 반드시 함께 GitHub 저장소 최상위에 업로드하세요. 방문객 탭은 본사를 목적지로 고정합니다. 방문 안내도는 축척 지도 아닌 개념도입니다.
