#lang racket
;; CMSC 331 Fall 2021 hw6.ss, Gabriel Gyaase, AL99657@UMBC.EDU
;(define null '())

(define (PASS . ARGS)
  ;; This is a a dummy function that takes any number of arguments and
  ;; always returns null.  You should replace calls to it with your
  ;; own scheme code.
  null)

;; problem one: chop and unchop
(define (chop l)
  ;; chop takes a proper list l with at least one element and returns
  ;; one like it with the last element removed.
  ;; Examples: (chop '(1 2))=>(1), (chop '(1))=>()
  (if (null? (cdr l))
      (list) ; Gives empty list if it's the last index.
      (cons (car l) (chop (cdr l)))) ; Otherwise, continues creating a cons.
  ; If it's not a list, return an empty list.
  )
(define (unchop l x)
  ;; Adds the new atom x to the end of the list given.
  (if (null? l) (list x)
      (if (null? (cdr l))
          (cons (car l) (cons x null))
          (cons (car l) (unchop (cdr l) x)))) ; Otherwise, continues creating a cons.
  ) ; If it's not a list, return an empty list.

;; problem two: shift-right and shift-left
; Had to define one function to find the last element.
(define (shift-right l)
  (if (null? l)
      (list)
      (if (null? (cdr l))(cons (car l) null)(cons (findlast l) (chop l)))
      )
  )
; Used in order to avoid the trivial "last" function
(define (findlast l)
  (if (list? l)
      (if (null? (cdr l))
          (car l)
          (findlast (cdr l))
          )
      (list l))
  )
(define (shift-left l)
  ;; Makes a list starting with the cdr, ending with the car using the recursive unchop
  (if (null? l)
      (list)
      (unchop (cdr l) (car l)))
  )
;; problem three: zipper?, zip and unzip

(define (zipper? l)
  (cond
    [(null? l) #t]
    [(not (list? l))#f]
    [(not (list? (car l)))#f]
    [(not (list? (cdr l)))#f]
    [(null? (car l))#f]
    [(not (= (getlength (car l)) 2)) #f]
    [else (cond [(not (list? (cdr l)))#f] [(null? (cdr l)) #t] [else (zipper? (cdr l))])])
  )
(define (getlength l)
  (cond
    [(null? l) 0]
    [(+ 1 (getlength (cdr l)))])
  )

(define (zip l1 l2)
  ;; ADD AN APPROPRIATE COMMENT
  (cond
    [(not (list? l1)) (l2)]
    [(not (list? l2)) (l1)]
   )
  (if (and (null? l1) (null? l2)) (list)
  (cons
   (cons (if (null? l1) (list)(car l1))
         (cons (if (null? l2) (list) (car l2)) null))
   (zip
    (if (null? l1)(list)(cdr l1))
    (if (null? l2)(list)(cdr l2))
    )))
  )

(define (unzip l) 
  ;; ADD AN APPROPRIATE COMMENT
  (cond
  [(null? l) (list (list) (list))]
  [else
      (if (null? (cdr l))
          (list (list (car(car l))) (cdr (car l)))
          (list
           (cons (car(car l)) (car (cons (car(unzip(cdr l))) null))); First part
           (cons(car(cdr(car l))) (car (cons(car(cdr(unzip(cdr l)))) null))
           ) ; Second part
          )
      )])
)
; (unzip '((a 1)(b 2)(c 3)(d 4)))
;(cons (car (car '((a 1)(b 2)(c 3))))
; (unzip '((a 1)(b 2)(c 3)))
; (unzip '((a 1)(b 2)(c 3)(d 4)))
(provide chop unchop
	 shift-left shift-right
	 zipper? zip unzip)
