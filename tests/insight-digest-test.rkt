#lang racket

(require rackunit
         "../src/util.rkt")

(module+ test
  (test-case "parse-tags handles empty input"
    (check-equal? (parse-tags "") '()))

  (test-case "parse-tags normalizes and trims"
    (check-equal? (parse-tags "  Impact , Student Success ,COHORT ")
                  '("impact" "student success" "cohort")))

  (test-case "format-digest includes counts"
    (define output (format-digest "2026-02-01" "2026-02-08" 5 2 3))
    (check-true (string-contains? output "Total insights: 5"))
    (check-true (string-contains? output "High/critical signals: 2"))
    (check-true (string-contains? output "Cohorts covered: 3"))))
