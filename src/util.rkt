#lang racket

(provide parse-tags format-digest)

(require racket/string)

(define (parse-tags tag-string)
  (if (or (not tag-string) (string=? tag-string ""))
      '()
      (filter (lambda (tag) (not (string=? tag "")))
              (map string-downcase
                   (map string-trim (string-split tag-string ","))))))

(define (format-digest start-date end-date total high-critical cohort-count)
  (string-join
   (list
    (format "Insight digest (~a to ~a)" start-date end-date)
    (format "- Total insights: ~a" total)
    (format "- High/critical signals: ~a" high-critical)
    (format "- Cohorts covered: ~a" cohort-count))
   "\n"))
