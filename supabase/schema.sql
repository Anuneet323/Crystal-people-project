create extension if not exists pgcrypto;
create table if not exists public.employees (
 id uuid primary key default gen_random_uuid(), name text not null, email text not null unique,
 department text not null, title text not null, avatar_color text not null default '#7667df', created_at timestamptz default now()
);
create table if not exists public.reviews (
 id uuid primary key default gen_random_uuid(), employee_id uuid not null references public.employees(id) on delete cascade,
 review_month date not null, output_quality int not null check(output_quality between 1 and 5),
 attendance int not null check(attendance between 1 and 5), teamwork int not null check(teamwork between 1 and 5),
 overall_score numeric(2,1) generated always as ((output_quality+attendance+teamwork)::numeric/3) stored,
 comment text not null check(char_length(trim(comment)) >= 8), created_at timestamptz default now(), unique(employee_id,review_month)
);
create index if not exists reviews_employee_month_idx on public.reviews(employee_id,review_month desc);
alter table public.employees enable row level security; alter table public.reviews enable row level security;
-- Demo-only policies. Replace with policies mapped to authenticated manager/employee profiles before production.
create policy "Authenticated users read employees" on public.employees for select to authenticated using(true);
create policy "Authenticated users read reviews" on public.reviews for select to authenticated using(true);
create policy "Authenticated users insert reviews" on public.reviews for insert to authenticated with check(true);
create policy "Authenticated users update reviews" on public.reviews for update to authenticated using(true) with check(true);
insert into public.employees(name,email,department,title,avatar_color) values
('Ava Patel','ava.patel@crystal.com','Product','Product Designer','#8b7cf6'),('Noah Williams','noah.williams@crystal.com','Engineering','Frontend Engineer','#4c9fba'),('Mia Chen','mia.chen@crystal.com','People','People Partner','#d58b69'),('Ethan Brooks','ethan.brooks@crystal.com','Engineering','Backend Engineer','#6e9c83'),('Sophia Garcia','sophia.garcia@crystal.com','Marketing','Marketing Lead','#c17bb5'),('Liam Johnson','liam.johnson@crystal.com','Operations','Operations Associate','#d3a44e'),('Isabella Brown','isabella.brown@crystal.com','Design','Visual Designer','#6b91d1'),('Lucas Martin','lucas.martin@crystal.com','Engineering','QA Engineer','#8a9b65'),('Amelia Davis','amelia.davis@crystal.com','Sales','Account Executive','#c17b7b'),('Oliver Wilson','oliver.wilson@crystal.com','Product','Product Analyst','#5b9b9b'),('Harper Moore','harper.moore@crystal.com','People','Recruiter','#9a83bd'),('Elijah Taylor','elijah.taylor@crystal.com','Finance','Finance Associate','#bd9166'),('Evelyn Anderson','evelyn.anderson@crystal.com','Marketing','Content Strategist','#7899c7'),('James Thomas','james.thomas@crystal.com','Engineering','Full Stack Engineer','#6c9a84'),('Charlotte Jackson','charlotte.jackson@crystal.com','Operations','Operations Lead','#b77b9a'),('Benjamin White','benjamin.white@crystal.com','Sales','Sales Associate','#a58b60'),('Sofia Harris','sofia.harris@crystal.com','Design','UX Researcher','#7c89c8'),('Henry Clark','henry.clark@crystal.com','Engineering','Platform Engineer','#5596ad'),('Eleanor Lewis','eleanor.lewis@crystal.com','People','People Operations','#b88b73'),('Alexander Young','alexander.young@crystal.com','Finance','Financial Analyst','#7c9b79') on conflict(email) do nothing;
