;;; helloworld.lisp — simple greeting script.
;;; Defines HELLO to print a greeting and system information.

(defun hello ()
  (format t "Hello World!~%")
  (format t "SBCL version: ~A~%" (lisp-implementation-version))
  (format t "Platform: ~A ~A (~A / ~A)~%"
          (software-type) (software-version)
          (machine-type) (machine-instance)))
(hello)
