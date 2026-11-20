#!/usr/bin/env sbcl --script
;;; helloworld.lisp — simple greeting script.
;;; Defines HELLO to print "Hello World!" and calls it.

(defun hello ()
  (format t "Hello World!~%"))
(hello)
(format t "SBCL version: ~A~%" (lisp-implementation-version))
(format t "Platform: ~A ~A (~A / ~A)~%" (software-type) (software-version) (machine-type) (machine-instance))
