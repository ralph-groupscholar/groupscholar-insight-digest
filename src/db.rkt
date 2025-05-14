#lang racket

(provide call-with-connection execute-sql-file!)

(require db
         racket/port
         racket/string
         "config.rkt")

(define (call-with-connection proc)
  (define conn
    (postgresql-connect
     #:server (hash-ref db-config 'host)
     #:port (hash-ref db-config 'port)
     #:user (hash-ref db-config 'user)
     #:password (hash-ref db-config 'password)
     #:database (hash-ref db-config 'database)
     #:ssl 'require))
  (dynamic-wind
    void
    (lambda () (proc conn))
    (lambda () (disconnect conn))))

(define (execute-sql-file! conn path)
  (define content (file->string path))
  (for ([statement (in-list (filter (lambda (s) (not (string=? s "")))
                                    (map string-trim (string-split content ";"))))])
    (query-exec conn statement)))
