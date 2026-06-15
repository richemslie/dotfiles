;; minimum packages

(rinit-load-config 'base 'package 'ui)

;; enable my mappings
(rxe/mapping)
(message "Done rxe/mapping")

;;
;;--- themes
;;

(use-package zenburn-theme
  :config (load-theme 'zenburn t))

;;
;; -- other packages
;;

(rinit-load-config 'miscell-packages
                   'dired
                   'programming
                   'org
                   'org-ext
                   'switch-buffer
                   'completion-vertico
                   'bindings)



;;
;;--- start the server.  we only run it in this mode
;;

(server-start)
