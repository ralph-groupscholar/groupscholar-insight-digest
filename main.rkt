#lang racket

(require racket/cmdline
         racket/pretty
         "src/db.rkt"
         "src/insights.rkt"
         "src/util.rkt")

(define (print-rows rows)
  (for ([row (in-list rows)])
    (pretty-print row)))

(define (command-init-db)
  (call-with-connection
   (lambda (conn)
     (execute-sql-file! conn "db/schema.sql")))
  (displayln "Schema applied."))

(define (command-seed)
  (call-with-connection
   (lambda (conn)
     (execute-sql-file! conn "db/seed.sql")))
  (displayln "Seed data inserted."))

(define (command-add)
  (define cohort #f)
  (define insight-type #f)
  (define severity #f)
  (define summary #f)
  (define action "")
  (define tags "")
  (define reported-by #f)
  (command-line
   #:once-each
   ["--cohort" value "Cohort name (e.g. 2026-Spring)" (set! cohort value)]
   ["--type" value "Insight type (e.g. engagement)" (set! insight-type value)]
   ["--severity" value "Severity: low|medium|high|critical" (set! severity value)]
   ["--summary" value "Summary" (set! summary value)]
   ["--action" value "Recommended action" (set! action value)]
   ["--tags" value "Comma-separated tags" (set! tags value)]
   ["--reported-by" value "Reporter email" (set! reported-by value)])
  (unless (and cohort insight-type severity summary reported-by)
    (error "Missing required fields: --cohort --type --severity --summary --reported-by"))
  (add-insight! cohort insight-type severity summary action (parse-tags tags) reported-by)
  (displayln "Insight added."))

(define (command-list)
  (define limit 10)
  (command-line
   #:once-each
   ["--limit" value "Number of rows" (set! limit (string->number value))])
  (print-rows (list-insights limit)))

(define (command-digest)
  (define days 7)
  (command-line
   #:once-each
   ["--days" value "Number of days" (set! days (string->number value))])
  (displayln (digest-insights! days)))

(command-line
 #:program "insight-digest"
 #:args (command . rest)
 (case command
   [("init-db") (command-init-db)]
   [("seed") (command-seed)]
   [("add") (command-add)]
   [("list") (command-list)]
   [("digest") (command-digest)]
   [else (begin
           (displayln "Commands: init-db | seed | add | list | digest")
           (exit 1))]))
