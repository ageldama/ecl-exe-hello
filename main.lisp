(in-package :cl-user)


(defpackage #:ecl-exe-hello
  (:use #:cl)
  (:export #:main))


(in-package :ecl-exe-hello)


(defun main (&rest args)
  (declare (ignore argS))
  (format t "Hello, ECL! ~a~%"
          (md5:md5sum-string "foobar")))

