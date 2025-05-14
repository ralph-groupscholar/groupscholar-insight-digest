create schema if not exists groupscholar_insight_digest;

create table if not exists groupscholar_insight_digest.insights (
  id bigserial primary key,
  cohort text not null,
  insight_type text not null,
  severity text not null check (severity in ('low', 'medium', 'high', 'critical')),
  summary text not null,
  action text,
  tags text[] not null default '{}',
  reported_by text not null,
  created_at timestamptz not null default now()
);

create index if not exists insights_created_at_idx
  on groupscholar_insight_digest.insights (created_at desc);

create index if not exists insights_cohort_idx
  on groupscholar_insight_digest.insights (cohort);

create table if not exists groupscholar_insight_digest.digest_runs (
  id bigserial primary key,
  start_date date not null,
  end_date date not null,
  generated_at timestamptz not null default now(),
  total_insights integer not null,
  high_critical integer not null,
  cohorts integer not null
);
