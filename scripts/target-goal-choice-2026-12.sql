-- 목표를 넘긴 뒤 학생이 고른 답 (마이페이지 "여기서 마무리할게요 / 더 할래요")
-- 값: NULL(아직 안 고름) | 'continue'(더 할래요) | 'finish'(마무리)
-- 쓰는 곳: 테스트룸 마이페이지(js/toefl-score.js), 공홈 관리자 성적 그래프·신청서 창
-- 이 칸이 없어도 화면은 깨지지 않는다(읽기는 따로 조회, 없으면 "아직 안 고름"으로 본다). 다만 고른 답이 저장되지 않는다.
-- 운영 DB에는 대표 승인 뒤에 한 번만 실행한다.

alter table public.applications
    add column if not exists target_goal_choice text;

alter table public.applications
    drop constraint if exists applications_target_goal_choice_check;
alter table public.applications
    add constraint applications_target_goal_choice_check
    check (target_goal_choice is null or target_goal_choice in ('continue', 'finish'));

comment on column public.applications.target_goal_choice is
    '목표를 넘긴 뒤 학생이 고른 답: continue(더 할래요) / finish(마무리) / NULL(아직 안 고름)';
