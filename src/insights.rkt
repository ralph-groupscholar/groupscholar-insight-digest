#lang racket

(provide add-insight! list-insights digest-insights!)

(require db
         racket/list
         racket/string
         "db.rkt"
         "util.rkt")

(define schema "groupscholar_insight_digest")

(define (add-insight! cohort insight-type severity summary action tags reported-by)
  (call-with-connection
   (lambda (conn)
     (query-exec conn
                 (string-append
                  "insert into " schema ".insights "
                  "(cohort, insight_type, severity, summary, action, tags, reported_by) "
                  "values ($1, $2, $3, $4, $5, $6, $7)")
                 cohort insight-type severity summary action (list->vector tags) reported-by))))

(define (list-insights limit)
  (call-with-connection
   (lambda (conn)
     (query-rows conn
                 (string-append
                  "select id, cohort, insight_type, severity, summary, action, tags, reported_by, created_at "
                  "from " schema ".insights "
                  "order by created_at desc limit $1")
                 limit))))

(define (digest-insights! days)
  (call-with-connection
   (lambda (conn)
     (define row
       (query-row conn
                  (string-append
                   "select "
                   "count(*) as total, "
                   "sum(case when severity in ('high','critical') then 1 else 0 end) as high_critical, "
                   "count(distinct cohort) as cohorts, "
                   "(current_date - $1::int) as start_date, "
                   "current_date as end_date "
                   "from " schema ".insights "
                   "where created_at >= (now() - ($1::text || ' days')::interval)")
                  days))
     (define total (vector-ref row 0))
     (define high-critical (or (vector-ref row 1) 0))
     (define cohorts (vector-ref row 2))
     (define start-date (vector-ref row 3))
     (define end-date (vector-ref row 4))
     (query-exec conn
                 (string-append
                  "insert into " schema ".digest_runs "
                  "(start_date, end_date, total_insights, high_critical, cohorts) "
                  "values ($1, $2, $3, $4, $5)")
                 start-date end-date total high-critical cohorts)
     (format-digest start-date end-date total high-critical cohorts))))
