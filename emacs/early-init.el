;; -*- lexical-binding: t -*-
;; early-init.el

;; Commentary:
;;
;; to debug initialisation, add --debug-init
;; also
;;(setq debug-on-error t)

;;; This is the basic code we copy into each configuration directory
;; We can set an alias like so:
;; alias emacs='/usr/bin/emacs -nw --init-directory ./home/rxe/.emacs_0'
;; alias emacsx='/usr/bin/emacs  --init-directory ./home/rxe/.emacs_1'

;; We copy his file.  And we symboilic link:
;; $ ln -s /home/rxe/working/configuration/emacs/configs/ rinit
;; and init.el is a default minimal config to get going

(add-to-list 'load-path (concat user-emacs-directory "/rinit/"))

;; Little helper function to make loading all my configs easier.
(defun rinit-load-config (&rest args)
  (dolist (arg args)
    ;; do timings
    (let ((start-time (float-time (current-time))))
      (require (intern (format "%s-config" arg)))
      (let* ((end-time (float-time (current-time)))
             (elapsed (- end-time start-time)))
        (message "%.3f seconds, to load config '%s'" elapsed arg)))))


(rinit-load-config 'early-init)
