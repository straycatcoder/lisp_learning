;;; helloworld.lisp — simple greeting script.
;;; Defines HELLO to print a greeting and system information.

(defun hello ()
  (format t "Hello World!~%")
  (format t "SBCL version: ~A~%" (lisp-implementation-version))
  (format t "Platform: ~A ~A (~A / ~A)~%"
          (software-type) (software-version)
          (machine-type) (machine-instance)))
(defun system-info ()
  (format t "~&--- System ---~%")
  (format t "Implementation: ~A ~A~%"
          (lisp-implementation-type) (lisp-implementation-version))
  (format t "Home directory: ~A~%" (user-homedir-pathname))
  (format t "Shell: ~A~%" (sb-ext:posix-getenv "SHELL"))   ; SBCL only
  (format t "Current package: ~A~%" (package-name *package*)))

(defun numbers-demo ()
  (format t "~&--- Numbers ---~%")
  (format t "Big integer: ~D~%" (expt 2 100))
  (format t "Exact fraction: ~A~%" (+ 1/3 1/6))
  (format t "Pi to 4 places: ~,4F~%" pi)
  (format t "Largest fixnum: ~D~%" most-positive-fixnum)
  (format t "In English: ~R~%" 2026))

(defun types-demo ()
  (format t "~&--- Types ---~%")
  (dolist (x (list 42 3.14 1/2 "hello" #\a 'foo (list 1 2) (vector 1 2)))
    (format t "~S has type ~A~%" x (type-of x))))

(defun time-demo ()
  (format t "~&--- Time ---~%")
  (multiple-value-bind (sec min hour day month year) (get-decoded-time)
    (format t "Now: ~D-~2,'0D-~2,'0D ~2,'0D:~2,'0D:~2,'0D~%"
            year month day hour min sec)))

(defun list-demo ()
  (format t "~&--- Lists ---~%")
  (let ((nums (loop for i from 1 to 5 collect i)))
    (format t "Numbers: ~{~A~^, ~}~%" nums)
    (format t "Squares: ~A~%" (mapcar (lambda (n) (* n n)) nums))
    (format t "Sum: ~D~%" (reduce #'+ nums))))

(system-info)
(numbers-demo)
(types-demo)
(time-demo)
(list-demo)
(hello)
