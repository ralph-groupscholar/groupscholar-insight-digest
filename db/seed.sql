insert into groupscholar_insight_digest.insights
  (cohort, insight_type, severity, summary, action, tags, reported_by, created_at)
values
  ('2026-Spring', 'engagement', 'high', 'Attendance dips for week 5 workshops', 'Schedule mentor-led reminders and offer makeup session', '{engagement,attendance}', 'ops@groupscholar.com', now() - interval '3 days'),
  ('2026-Spring', 'financial', 'medium', 'FAFSA verification requests increased', 'Provide office hours for document support', '{financial,compliance}', 'financial-aid@groupscholar.com', now() - interval '2 days'),
  ('2026-Fall', 'academic', 'critical', 'Midterm grades slipping for STEM cohort', 'Coordinate tutoring blitz and instructor check-ins', '{academic,performance}', 'coaches@groupscholar.com', now() - interval '1 day'),
  ('2026-Fall', 'wellbeing', 'low', 'Positive sentiment spike after community night', 'Capture testimonials for storytelling', '{wellbeing,community}', 'programs@groupscholar.com', now() - interval '4 days');

insert into groupscholar_insight_digest.digest_runs
  (start_date, end_date, total_insights, high_critical, cohorts, generated_at)
values
  (current_date - 7, current_date, 4, 2, 2, now());
