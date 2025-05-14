#lang racket

(provide db-config)

(define (env key [default #f])
  (define val (getenv key))
  (if (and val (not (string=? val ""))) val default))

(define db-config
  (hash
   'host (or (env "GS_DB_HOST") (env "PGHOST") "db-acupinir.groupscholar.com")
   'port (string->number (or (env "GS_DB_PORT") (env "PGPORT") "23947"))
   'user (or (env "GS_DB_USER") (env "PGUSER") "ralph")
   'password (or (env "GS_DB_PASSWORD") (env "PGPASSWORD") "")
   'database (or (env "GS_DB_NAME") (env "PGDATABASE") "ralph")))
