(setq h (parse-integer (car *args*)))

(setq p (make-array 3 :initial-element (make-list 0)))

(let ((i 0))
  (loop
    (if (>= i h) (return i))
    (push (- h i) (aref p 0))
    (incf i)))

(defun print-result (step) (format t "--- step ~A ---~%~A~%~A~%~A~%" step (reverse (aref p 0)) (reverse (aref p 1)) (reverse (aref p 2))))
(print-result (setq step 0))

(defun move (n q1 q2 q3)
  (if (> n 1) (move (- n 1) q1 q3 q2))
  (push (pop (aref p q1)) (aref p q3))
  (print-result (incf step))
  (if (> n 1) (move (- n 1) q2 q1 q3)))

(move h 0 1 2)
