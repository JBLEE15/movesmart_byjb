-- Supabase SQL Editor에서 실행하세요. 공개 후기 서비스용 최소 스키마.
create table if not exists public.route_reviews (
 id bigint generated always as identity primary key,
 route_key text not null check (char_length(route_key) between 5 and 600),
 origin text not null check (char_length(origin) between 1 and 120),
 destination text not null check (char_length(destination) between 1 and 120),
 travel_mode text not null check (travel_mode in ('transit','driving','walking')),
 nickname text not null check (char_length(btrim(nickname)) between 2 and 20),
 rating smallint not null check (rating between 1 and 5),
 body text not null check (char_length(btrim(body)) between 10 and 500),
 travel_tip text check (travel_tip is null or char_length(travel_tip) <= 200),
 status text not null default 'published' check (status in ('published','hidden')),
 created_at timestamptz not null default now()
);
-- 기존 테이블에도 새 선택 항목 추가
alter table public.route_reviews add column if not exists travel_tip text;
create index if not exists route_reviews_lookup on public.route_reviews(route_key,created_at desc) where status='published';
alter table public.route_reviews enable row level security;
revoke all on public.route_reviews from anon, authenticated;
grant select (nickname,rating,body,travel_tip,created_at,route_key,status) on public.route_reviews to anon;
grant insert (route_key,origin,destination,travel_mode,nickname,rating,body,travel_tip) on public.route_reviews to anon;
drop policy if exists "public_read_published" on public.route_reviews;
create policy "public_read_published" on public.route_reviews for select to anon using (status='published');
drop policy if exists "anonymous_submit_reviews" on public.route_reviews;
create policy "anonymous_submit_reviews" on public.route_reviews for insert to anon with check (status='published');
-- 운영자는 Supabase Table Editor에서 status를 hidden으로 바꿔 후기를 숨길 수 있습니다.
-- 중요: 공개 익명 쓰기이므로 자동 스팸/도배 방어는 없습니다. 공개 확장 전 CAPTCHA 및 서버 측 rate limit을 추가하세요.
