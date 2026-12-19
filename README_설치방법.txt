요양원 근무표 메이커 v2 설치 안내

[1] HTML 실행
1. index.html 파일을 더블클릭하면 브라우저에서 열립니다.
2. 먼저 '직원 관리'에서 요양보호사 이름을 등록합니다.
3. '월별 조건'에서 해당 월 직원 1인당 휴무일 수를 입력합니다.
   기본값은 11일이며, 매월 10일·11일 등으로 바꿀 수 있습니다.
4. 목욕일 주간 6명, 일반일 주간 5~6명, 야간 2명은 기본값입니다.
5. '희망 휴무'에서 직원별 필수 휴무 날짜를 입력합니다.
6. '근무표'에서 자동 근무표 생성을 누릅니다.
7. 날짜 칸을 누르면 개별 근무를 수정할 수 있고, PNG 저장으로 이미지 내보내기가 가능합니다.

[2] GitHub Pages 공개 배포
1. https://github.com 에 로그인합니다.
2. 오른쪽 위 + 버튼 > New repository를 누릅니다.
3. 저장소 이름을 care-roster-maker 로 입력합니다.
4. Public을 선택하고 Create repository를 누릅니다.
5. Add file > Upload files를 누릅니다.
6. index.html 파일을 끌어다 놓고 Commit changes를 누릅니다.
7. 저장소의 Settings > Pages로 이동합니다.
8. Build and deployment에서 Deploy from a branch를 선택합니다.
9. Branch는 main, 폴더는 /(root)를 선택하고 Save를 누릅니다.
10. 잠시 후 표시되는 https://사용자이름.github.io/care-roster-maker/ 주소로 접속합니다.

[3] Supabase 클라우드 동기화 설정
1. https://supabase.com 에 가입하고 New project를 만듭니다.
2. 프로젝트 생성 후 왼쪽 SQL Editor > New query를 누릅니다.
3. 함께 제공된 supabase_setup.sql 내용을 붙여넣고 Run을 누릅니다.
4. Project Settings > API 또는 Connect 메뉴에서 Project URL과 anon/public key(또는 publishable key)를 확인합니다.
5. 웹사이트의 '클라우드 설정'에 Project URL과 공개용 anon/public key를 입력하고 연결 설정 저장을 누릅니다.
6. 이메일과 비밀번호를 입력하고 회원가입한 뒤 로그인합니다.
7. 다른 컴퓨터·휴대폰에서도 같은 주소로 접속해 같은 URL/key와 같은 계정으로 로그인합니다.
8. 로그인된 기기에서 직원·조건·희망 휴무·근무표를 수정하면 약 1.2초 뒤 클라우드에 자동 저장됩니다.
9. 다른 기기에서 같은 계정으로 로그인하면 기존 클라우드 자료를 불러올 수 있습니다. 이미 로그인한 상태에서 다른 기기에서 바꾼 자료를 가져오려면 '클라우드에 저장/불러오기'를 눌러 클라우드 자료를 선택하세요.
10. 두 기기에서 같은 자료를 동시에 수정하면 나중에 저장한 쪽이 덮어쓸 수 있으므로, 동시에 편집하지 않는 것을 권장합니다.

보안 주의
- GitHub에는 index.html 같은 프로그램 코드만 올립니다.
- 직원 명단과 근무표 데이터는 Supabase에 저장됩니다.
- Supabase의 anon/public 또는 publishable key만 웹사이트에 입력합니다.
- service_role / secret key는 절대 HTML, GitHub 또는 브라우저에 넣지 마세요.
- Supabase SQL의 Row Level Security 정책은 로그인 사용자가 자기 데이터만 보도록 제한합니다.
- 직원 이름과 일정이 공개되어도 괜찮다고 하셨더라도, 실제 개인 정보이므로 공개 저장소에 실제 명단이나 근무표 데이터를 업로드하지 않는 구성을 권장합니다.

[4] 현재 버전의 자동 생성에 관한 주의
- 자동 생성은 입력한 휴무일·필수 희망 휴무·일일 인원·주야간 전환 조건을 만족하는 배치를 여러 번 탐색합니다.
- 탐색에서 해답을 찾지 못한 경우, 수학적으로 절대 불가능하다고 단정하지 않고 '자동 탐색에서 찾지 못함'으로 안내합니다.
- 야간 근무 횟수는 가능한 범위에서 균등하게 배분합니다.
- 실제 사용 전에는 관리자가 근무표를 확인해야 합니다.
